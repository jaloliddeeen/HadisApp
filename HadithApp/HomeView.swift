//
//  HomeView.swift
//  HadithApp
//
//  Created by Jaloliddin Esonboyev on 09/08/2026.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @State private var showSideMenu: Bool = false
    @State private var showDailyHadithDetails: Bool = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                List {
                    if viewModel.shouldShowFeaturedCard {
                        FeaturedHadithCard(
                            text: viewModel.featuredHadithText,
                            onClose: viewModel.dismissFeaturedCard,
                            onMoreDetails: {
                                if viewModel.dailyHadith != nil {
                                    showDailyHadithDetails = true
                                }
                            }
                        )
                        .listRowSeparator(.hidden)
                        .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 8, trailing: 16))
                        .transition(.opacity.combined(with: .scale))
                    }
                    
                    Text("Hadiths")
                        .font(.title.bold())
                        .foregroundStyle(.primary)
                        .listRowSeparator(.hidden)
                        .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 4, trailing: 16))
                    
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
                                Task { await viewModel.loadHadith() }
                            }
                            .buttonStyle(.borderedProminent)
                        }
                        .listRowSeparator(.hidden)
                    } else if viewModel.filteredHadith.isEmpty {
                        ContentUnavailableView.search(text: viewModel.searchText)
                            .listRowSeparator(.hidden)
                    } else {
                        ForEach(Array(viewModel.filteredHadith.enumerated()), id: \.element.id) { index, item in
                            NavigationLink(destination: HadithDetailsView(hadith: HadithDetailsFoundation(from: item))) {
                                HadithRowView(index: index + 1, hadith: item)
                            }
                            .task {
                                await viewModel.loadMoreIfNeeded(currentItem: item)
                            }
                        }
                    }
                }
                .listStyle(.plain)
                .refreshable {
                    await viewModel.refreshHadith()
                }
                
                .searchable(text: $viewModel.searchText, prompt: "Search hadiths")
                .navigationBarTitleDisplayMode(.inline)
                
                .navigationDestination(isPresented: $showDailyHadithDetails) {
                    if let daily = viewModel.dailyHadith {
                        HadithDetailsView(hadith: HadithDetailsFoundation(from: daily))
                    }
                }
                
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
                            .frame(width: 42, height: 42)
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
            if viewModel.hadithList.isEmpty {
                await viewModel.loadHadith()
            }
        }
    }
}

#Preview {
    HomeView()
}
