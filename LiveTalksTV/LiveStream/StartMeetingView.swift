//
//  StartMeetingView.swift
//  LiveTalksTV
//
//  Created by Jaloliddin Esonboyev on 16/12/2026.
//

import PhotosUI
import SwiftUI

struct StartMeetingView: View {
    @State private var viewModel = StartMeetingViewModel()
    
    var body: some View {
        Form {
            photoUploadSection
            topicSection
            streamOptionsSection
            mediaDevicesSection
            copyLinkSection
        }
        .navigationTitle("Start new meeting")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.hidden, for: .tabBar)
        .listSectionSpacing(.compact)
        .contentMargins(.top, 0, for: .scrollContent)
        .safeAreaInset(edge: .bottom) {
            PrimaryActionButton(
                title: "Start new meeting",
                backgroundColor: .appGreen,
                action: viewModel.continueToMeeting
            )
            .padding(.horizontal)
            .padding(.top, 8)
            .padding(.bottom, 12)
            .background(Color(uiColor: .systemGroupedBackground))
        }
        .onChange(of: viewModel.selectedPhotoItem) {
            Task {
                await viewModel.loadSelectedPhoto()
            }
        }
        .navigationDestination(isPresented: $viewModel.navigateToLiveStream) {
            HostLiveRoomView(
                topic: viewModel.topic,
                startWithMic: viewModel.startWithMic,
                startWithCamera: viewModel.startWithCamera
            )
        }
    }
    
    private var photoUploadSection: some View {
        let selectedImage = viewModel.selectedImage

        return Section {
            PhotosPicker(
                selection: $viewModel.selectedPhotoItem,
                matching: .images,
                photoLibrary: .shared()
            ) {
                if let selectedImage {
                    selectedImage
                        .resizable()
                        .scaledToFill()
                        .frame(height: 150)
                        .frame(maxWidth: .infinity)
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                } else {
                    VStack(spacing: 8) {
                        Image(systemName: "icloud.and.arrow.up")
                            .font(.title2)
                            .foregroundStyle(.secondary)

                        HStack(spacing: 4) {
                            Text("Photo upload")
                                .foregroundStyle(.primary)
                            Text("(Optional)")
                                .foregroundStyle(.secondary)
                        }
                        .font(.subheadline.weight(.medium))

                        Text("Max size: 4.0 MB")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .overlay {
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .strokeBorder(style: StrokeStyle(lineWidth: 1, dash: [5]))
                            .foregroundStyle(.secondary.opacity(0.4))
                    }
                }
            }
            .buttonStyle(.plain)
            .overlay(alignment: .topTrailing) {
                if selectedImage != nil {
                    Button(action: viewModel.removeSelectedPhoto) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title2)
                            .foregroundStyle(.white, .black.opacity(0.6))
                            .padding(8)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Remove photo")
                }
            }
            .listRowBackground(Color.clear)
            .listRowInsets(EdgeInsets(top: 2, leading: 0, bottom: 4, trailing: 0))
        }
    }
    
    private var topicSection: some View {
        Section {
            TextField("Add a topic", text: $viewModel.topic)
                .textInputAutocapitalization(.sentences)
        }
    }
    
    private var streamOptionsSection: some View {
        Section {
            Toggle(isOn: $viewModel.isMembersOnly) {
                HStack(spacing: 8) {
                    Label {
                        Text("Members only")
                    } icon: {
                        Image(systemName: "person.2.fill")
                            .foregroundStyle(Color.appBlue)
                    }
                }
            }
            .tint(Color.appGreen)
            
            Toggle(isOn: $viewModel.isRecordingEnabled) {
                Label {
                    Text("Recording")
                } icon: {
                    Image(systemName: "recordingtape")
                        .foregroundStyle(Color.appBlue)
                }
            }
            .tint(Color.appGreen)
        }
    }
    
    private var mediaDevicesSection: some View {
        Section {
            Toggle(isOn: $viewModel.startWithMic) {
                Label {
                    Text("Start with mic")
                } icon: {
                    Image(systemName: "mic.fill")
                        .foregroundStyle(Color.appBlue)
                }
            }
            .tint(Color.appGreen)

            Toggle(isOn: $viewModel.startWithCamera) {
                Label {
                    Text("Start with camera")
                } icon: {
                    Image(systemName: "video.fill")
                        .foregroundStyle(Color.appBlue)
                }
            }
            .tint(Color.appGreen)
        }
    }
    
    private var copyLinkSection: some View {
        Section {
            Button(action: viewModel.copyMeetingURL) {
                HStack(spacing: 8) {
                    Image(systemName: viewModel.isLinkCopied ? "checkmark" : "doc.on.doc")
                        .font(.subheadline.weight(.medium))
                        .imageScale(.medium)

                    Text(viewModel.isLinkCopied ? "Link copied" : "Copy link")
                        .font(.body.weight(.medium))
                }
                .foregroundStyle(viewModel.isLinkCopied ? Color.appGreen : .primary)
                .frame(maxWidth: .infinity, alignment: .center)
            }
            .buttonStyle(.plain)
        }
    }
}

#Preview {
    NavigationStack {
        StartMeetingView()
    }
}
