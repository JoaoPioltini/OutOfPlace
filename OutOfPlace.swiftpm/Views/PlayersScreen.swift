//
//  SwiftUIView.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 19/01/26.
//

import SwiftUI

struct PlayersScreen: View {
    @Binding var players: [Player]
    @State private var editingPlayerID: UUID? = nil
    @State private var editedName: String = ""
    @State private var showLimitAlert = false
    
    private let availableIcons = PlayerIcon.allCases
    private let maximumPlayers = GameViewModel.maximumPlayers

    var body: some View {
        ZStack {
            Background()

            VStack(spacing: 8) {

                VStack {
                    Image(systemName: "person.3")
                        .font(.largeTitle)
                        .foregroundStyle(Color.buttonColor)

                    Text("\(players.count)")
                        .accessibilityIdentifier("players.count")
                        .font(.largeTitle)
                        .foregroundStyle(Color.buttonColor)
                }

                Text("Swipe left to delete")
                    .font(.caption)
                    .foregroundStyle(Color.buttonColor.opacity(0.7))

                List {
                    ForEach(players) { player in
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .foregroundStyle(Color.buttonColor)
                                .frame(height: 80)

                            HStack {
                                Image(systemName: player.iconName.rawValue)
                                    .foregroundStyle(Color.black)

                                if editingPlayerID == player.id {
                                    TextField("Name", text: $editedName)
                                        .textFieldStyle(.roundedBorder)
                                        .onSubmit {
                                            if let index = players.firstIndex(where: { $0.id == player.id }) {
                                                players[index].name = editedName
                                            }
                                            editingPlayerID = nil
                                        }
                                } else {
                                    Text(player.name)
                                        .foregroundStyle(.black)
                                }

                                Spacer()

                                Button {
                                    editingPlayerID = player.id
                                    editedName = player.name
                                } label: {
                                    Image(systemName: "pencil")
                                        .foregroundStyle(Color.black)
                                        .accessibilityLabel("Edit player name")
                                }
                            }
                            .padding(.horizontal)
                        }
                        .frame(maxWidth: 320)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .listRowBackground(Color.clear)
                        .listRowSeparator(.hidden)
                        .listRowInsets(EdgeInsets(top: 6, leading: 0, bottom: 6, trailing: 0))
                        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                            Button(role: .destructive) {
                                if players.count > GameViewModel.minimumPlayers,
                                   let index = players.firstIndex(where: { $0.id == player.id }) {
                                    players.remove(at: index)
                                }
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                            .disabled(players.count <= GameViewModel.minimumPlayers)
                        }
                    }
                }
                .frame(maxHeight: 460)
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
                .background(Color.clear)

                Button {
                    if players.count < maximumPlayers {
                        let icon = availableIcons[players.count % availableIcons.count]
                        players.append(
                            Player(
                                name: "Player \(players.count + 1)",
                                iconName: icon,
                                hasSeenWord: false,
                                role: .civilian
                            )
                        )
                    } else {
                        showLimitAlert = true
                    }
                } label: {
                    ZStack {
                        Circle()
                            .foregroundStyle(Color.buttonColor)
                            .frame(width: 44, height: 44)

                        Image(systemName: "plus")
                            .foregroundStyle(Color.black)
                    }
                    .padding(.top)
                }
                .accessibilityLabel("Add player")
                .accessibilityIdentifier("players.add")

                Spacer()
            }
            .padding(.top)
            .safeAreaInset(edge: .top) {
                Color.clear.frame(height: 40)
            }
        }
        .alert("Maximum of \(maximumPlayers) players reached", isPresented: $showLimitAlert) {
            Button("OK", role: .cancel) { }
        }
    }
}

#Preview {
    PlayersScreen(players: .constant([
        Player(name: "jogador 1", iconName: .cloud, hasSeenWord: false, role: .impostor),
        Player(name: "jogador 2", iconName: .cloud, hasSeenWord: false, role: .impostor)
    ]))
}
