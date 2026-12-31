//
//  HomeView.swift
//  HadisApp
//
//  Created by Jaloliddin Esonboyev on 09/08/2026.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @State private var showSideMenu: Bool = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                List {
                    if viewModel.shouldShowFeaturedCard {
                        FeaturedHadithCard(
                            text: viewModel.featuredHadisText,
                            onClose: viewModel.dismissFeaturedCard
                        )
                        .listRowSeparator(.hidden)
                        .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 8, trailing: 16))
                        .transition(.opacity.combined(with: .scale))
                    }
                    
                    Section {
                        if viewModel.isLoading {
                            ProgressView("Loading...")
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 40)
                                .listRowSeparator(.hidden)
                        } else if let error = viewModel.errorMessage {
                            ContentUnavailableView {
                                Label("Error", systemImage: "exclamationmark.triangle")
                            } description: {
                                Text(error)
                            } actions: {
                                Button("Try again") {
                                    Task { await viewModel.loadHadis() }
                                }
                                .buttonStyle(.borderedProminent)
                            }
                            .listRowSeparator(.hidden)
                        } else if viewModel.filteredHadis.isEmpty {
                            ContentUnavailableView.search(text: viewModel.searchText)
                                .listRowSeparator(.hidden)
                        } else {
                            ForEach(Array(viewModel.filteredHadis.enumerated()), id: \.element.id) { index, item in
                                NavigationLink(destination: HadithDetailsView(hadis: HadithDetailsFoundation(from: item))) {
                                    HadithRowView(index: index + 1, hadith: item)
                                }
                                .task {
                                    await viewModel.loadMoreIfNeeded(currentItem: item)
                                }
                            }
                        }
                    } header: {
                        Text("Hadislar")
                            .font(.title2.bold())
                            .foregroundStyle(.primary)
                            .textCase(nil)
                    }
                }
                .listStyle(.plain)
                .refreshable {
                    await viewModel.loadHadis()
                }
                .searchable(text: $viewModel.searchText, prompt: "Search hadiths")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button {
                            withAnimation(.easeInOut(duration: 0.25)) {
                                showSideMenu.toggle()
                            }
                        } label: {
                            Image(systemName: "line.3.horizontal")
                        }
                        .accessibilityLabel("Menu")
                    }
                    
                    ToolbarItem(placement: .principal) {
                        Image("logo_small_svg")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 36, height: 36)
                    }
                    
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            // Notification action
                        } label: {
                            Image(systemName: "bell")
                        }
                        .accessibilityLabel("Notifications")
                    }
                }
                
                SideMenuView(isShowing: $showSideMenu)
            }
        }
        .task {
            if viewModel.hadisList.isEmpty {
                await viewModel.loadHadis()
            }
        }
    }
}

#Preview {
    HomeView()
}
