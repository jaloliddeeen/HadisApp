//
//  HomeView.swift
//  HadisApp
//
//  Created by Jaloliddin Esonboyev on 09/08/2026.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @FocusState private var isSearchFocused: Bool
    @State private var showSideMenu: Bool = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                VStack(spacing: 0) {
                    headerView
                        .padding(.horizontal, 8)
                        .padding(.bottom, 10)
                        .background(.ultraThinMaterial)
                    
                    ScrollView(.vertical, showsIndicators: false) {
                        VStack(alignment: .leading, spacing: 20) {
                            Spacer()
                            
                            searchBar
                            
                            if viewModel.shouldShowFeaturedCard {
                                FeaturedHadithCard(
                                    text: viewModel.featuredHadisText,
                                    onClose: viewModel.dismissFeaturedCard
                                )
                                .transition(.opacity.combined(with: .scale))
                            }
                            
                            Text("Hadislar")
                                .font(.title)
                                .fontWeight(.bold)
                                .padding(.top, 4)
                            
                            if viewModel.isLoading {
                                ProgressView("Yuklanmoqda...")
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 40)
                            } else if let error = viewModel.errorMessage {
                                VStack(spacing: 12) {
                                    Text(error)
                                        .foregroundColor(.red)
                                        .multilineTextAlignment(.center)
                                    Button("Qayta urinish") {
                                        Task { await viewModel.loadHadis() }
                                    }
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 40)
                            } else if viewModel.filteredHadis.isEmpty {
                                emptySearchView
                            } else {
                                hadisListView
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 24)
                    }
                }
                .navigationBarHidden(true)
                
                SideMenuView(isShowing: $showSideMenu)
            }
        }
        .task {
            if viewModel.hadisList.isEmpty {
                await viewModel.loadHadis()
            }
        }
    }
    
    private var headerView: some View {
        HStack {
            Button(action: {
                withAnimation(.easeInOut(duration: 0.25)) {
                    showSideMenu.toggle()
                }
            }) {
                Image(systemName: "line.3.horizontal")
                    .font(.system(size: 24, weight: .regular))
                    .foregroundColor(.primary)
            }
            
            Spacer()
            
            Image("logo_small_svg")
                .resizable()
                .scaledToFit()
                .frame(width: 40, height: 50)
            
            Spacer()
            
            Button(action: {}) {
                Image(systemName: "bell")
                    .font(.system(size: 24, weight: .regular))
                    .foregroundColor(.primary)
            }
        }
    }
    
    private var searchBar: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)
            
            TextField("Hadislarni izlash", text: $viewModel.searchText)
                .focused($isSearchFocused)
                .autocorrectionDisabled()
            
            if !viewModel.searchText.isEmpty {
                Button(action: {
                    viewModel.clearSearch()
                    isSearchFocused = false
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.gray)
                }
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color(.systemGray4), lineWidth: 1)
        )
    }
    
    private var emptySearchView: some View {
        VStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 40))
                .foregroundColor(.gray.opacity(0.6))
                .padding(12)
            
            Text("Hech narsa topilmadi")
                .font(.headline)
                .foregroundColor(.primary)
                .padding(.bottom, -4)
            
            Text("“\(viewModel.searchText)” bo‘yicha hech qanday natija topilmadi")
                .font(.subheadline)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
    }
    
    private var hadisListView: some View {
        LazyVStack(alignment: .leading, spacing: 10) {
            ForEach(Array(viewModel.filteredHadis.enumerated()), id: \.element.id) { index, item in
                NavigationLink(destination: HadithDetailsView(hadis: HadithDetailsFoundation(from: item))) {
                    HadithRowView(index: index + 1, hadith: item)
                }
                .buttonStyle(PlainButtonStyle())
                .task {
                    await viewModel.loadMoreIfNeeded(currentItem: item)
                }
                
                if index < viewModel.filteredHadis.count - 1 {
                    Divider()
                        .padding(.leading, 46)
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
