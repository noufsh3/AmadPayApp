//
//  TipsView.swift
//  Amad Pay
//
//  Created by Nouf AlShalhoub on 31/07/2025.
//

import SwiftUI
import PhotosUI


struct TipsView: View {
    @State private var tabProgress: CGFloat = 0
    @State private var selectedTab: TipsTab?
    @State private var containerSize: CGSize = .zero
    @Environment(\.colorScheme) private var scheme
    @State private var showImagePicker = false


    let primaryColor = Color(red: 9/255, green: 33/255, blue: 52/255)
    let primaryColor2 = Color(red: 9/255, green: 33/255, blue: 52/255)

    var body: some View {
        NavigationStack{
            VStack(spacing: 15) {
                //Tips Page
                Text("Tips")
                    .font(.system(size: 24, weight: .bold))
                    .overlay(
                        LinearGradient(
                            colors: [primaryOrangeColor, primaryPurpleColor],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                        .mask(
                            Text("Tips")
                                .font(.system(size: 24, weight: .bold))
                        )
                    )
                TipsTabBar()
                
                TabPager()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .background(primaryColor)
        }.tint(primaryOrangeColor)
    }
    

    @ViewBuilder
    func TabPager() -> some View {
        GeometryReader{
            let size = $0.size
            ScrollView(.horizontal) {
                LazyHStack(spacing: 0) {
                    ForyouTipsView(color: .blue).containerRelativeFrame(.horizontal).id(TipsTab.forYou)
                    generalTipsView(color: .blue).containerRelativeFrame(.horizontal).id(TipsTab.general)
                    ScanItemsView(color: .red).containerRelativeFrame(.horizontal).id(TipsTab.addProducts)
                }
                .scrollTargetLayout()
                .OffsetX { value in
                    let progress = -value / (size.width * CGFloat(TipsTab.allCases.count - 1))
                    tabProgress = max(min(progress, 1), 0)
                    print(containerSize.width)
                }
            }
            .scrollPosition(id: $selectedTab)
            .scrollIndicators(.hidden)
            .scrollTargetBehavior(.paging)
            .background(
                GeometryReader { geo in
                    Color.clear
                        .preference(key: SizePreferenceKey.self, value: geo.size)
                }
            )
            .onPreferenceChange(SizePreferenceKey.self) { size in
                containerSize = size
            }
        }
    }
    
    
    // MARK: - Size PreferenceKey
    
    struct SizePreferenceKey: PreferenceKey {
        static var defaultValue: CGSize = .zero
        static func reduce(value: inout CGSize, nextValue: () -> CGSize) {
            value = nextValue()
        }
    }
    // Tips Tab Bar
    @ViewBuilder
    func TipsTabBar() -> some View {
        HStack(spacing: 0) {
            ForEach(TipsTab.allCases, id: \.rawValue) { tab in
                VStack(spacing: 5) {

                    Text(tab.rawValue)
                        .bold()
                        .font(.system(size: 14))
                        .foregroundColor(.white)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .contentShape(Capsule())
                .onTapGesture {
                    withAnimation(.snappy) {
                        selectedTab = tab
                    }
                }
            }
        }
        .tabMask(tabProgress)
        .background {
            GeometryReader { geo in
                let width = geo.size.width / CGFloat(TipsTab.allCases.count)
                RoundedRectangle(cornerRadius: 0)
                    .fill(scheme == .dark ? .black : primaryColor)
                    .frame(width: width)
                    .offset(x: tabProgress * (geo.size.width - width))
                    
            }
        }
        .background(.gray.opacity(0.1), in: RoundedRectangle(cornerRadius: 15))
        .padding(.horizontal, 15)
    }
}

struct ForyouTipsView: View {
    let color: Color

    var body: some View {
        ScrollView(.vertical) {
            Text("These offers are based on your analytics, and your monthly purchase history.")
                .foregroundColor(.white)
                .font(.headline)
                .multilineTextAlignment(.leading)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.black.opacity(0.2))
            
            Image( "tamimi")
                .resizable()
                .scaledToFit()
                .frame(width: 150, height: 120)
                .foregroundColor(.white)
                .padding(.bottom, -30)
            
            LazyVGrid(columns: Array(repeating: GridItem(), count: 2)) {
             

                RoundedRectangle(cornerRadius: 15)
                    .fill(.black.gradient.opacity(0.2))
                    .frame(height: 150)
                    .overlay(
                        HStack(spacing: 15) {
                            Image( "apple")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.white)

                            VStack(alignment: .leading, spacing: 5) {
                                Text("1 Kg Apple")
                                    .bold()
                                    .foregroundColor(primaryOrangeColor)
                                HStack{
                                    Image( "sar")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)

                                    Text("3")
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundColor(.white.opacity(0.9))
                                }}

                            Spacer()
                        }
                        .padding()
                    )
                
                
                RoundedRectangle(cornerRadius: 15)
                    .fill(.black.gradient.opacity(0.2))
                    .frame(height: 150)
                    .overlay(
                        HStack(spacing: 15) {
                            Image( "toast")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.white)

                            VStack(alignment: .leading, spacing: 5) {
                                Text("Toast")
                                    .bold()
                                    .foregroundColor(primaryOrangeColor)
                                HStack{
                                    Image( "sar")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)

                                    Text("4")
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundColor(.white.opacity(0.9))
                                }}

                            Spacer()
                        }
                        .padding()
                    )
                
                
                RoundedRectangle(cornerRadius: 15)
                    .fill(.black.gradient.opacity(0.2))
                    .frame(height: 150)
                    .overlay(
                        HStack(spacing: 15) {
                            Image( "banana")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.white)

                            VStack(alignment: .leading, spacing: 5) {
                                Text("Banana")
                                    .bold()
                                    .foregroundColor(primaryOrangeColor)
                                HStack{
                                    Image( "sar")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)

                                    Text("2")
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundColor(.white.opacity(0.9))
                                }}

                            Spacer()
                        }
                        .padding()
                    )
                
                
                RoundedRectangle(cornerRadius: 15)
                    .fill(.black.gradient.opacity(0.2))
                    .frame(height: 150)
                    .overlay(
                        HStack(spacing: 15) {
                            Image( "milk")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.white)

                            VStack(alignment: .leading, spacing: 5) {
                                Text("Milk")
                                    .bold()
                                    .foregroundColor(primaryOrangeColor)
                                HStack{
                                    Image( "sar")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)

                                    Text("3")
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundColor(.white.opacity(0.9))
                                }}

                            Spacer()
                        }
                        .padding()
                    )
                RoundedRectangle(cornerRadius: 15)
                    .fill(.black.gradient.opacity(0.2))
                    .frame(height: 150)
                    .overlay(
                        HStack(spacing: 15) {
                            Image( "nivea")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.white)

                            VStack(alignment: .leading, spacing: 5) {
                                Text("Nivea")
                                    .bold()
                                    .foregroundColor(primaryOrangeColor)
                                HStack{
                                    Image( "sar")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)

                                    Text("12")
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundColor(.white.opacity(0.9))
                                }}

                            Spacer()
                        }
                        .padding()
                    )
                
                RoundedRectangle(cornerRadius: 15)
                    .fill(.black.gradient.opacity(0.2))
                    .frame(height: 150)
                    .overlay(
                        HStack(spacing: 15) {
                            Image( "yogurt")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.white)

                            VStack(alignment: .leading, spacing: 5) {
                                Text("Yogurt")
                                    .bold()
                                    .foregroundColor(primaryOrangeColor)
                                HStack{
                                    Image( "sar")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)

                                    Text("1")
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundColor(.white.opacity(0.9))
                                }}

                            Spacer()
                        }
                        .padding()
                    )



            }
            .padding(15)
        }
        .scrollIndicators(.hidden)
    }
}

struct generalTipsView: View {
    let color: Color

    var body: some View {
        ScrollView(.vertical) {
            Image( "tamimi")
                .resizable()
                .scaledToFit()
                .frame(width: 150, height: 120)
                .foregroundColor(.white)
                .padding(.bottom, -30)
            
            LazyVGrid(columns: Array(repeating: GridItem(), count: 2)) {
             

                RoundedRectangle(cornerRadius: 15)
                    .fill(.black.gradient.opacity(0.2))
                    .frame(height: 150)
                    .overlay(
                        HStack(spacing: 15) {
                            Image( "oil")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.white)

                            VStack(alignment: .leading, spacing: 5) {
                                Text("Oil")
                                    .bold()
                                    .foregroundColor(primaryOrangeColor)
                                HStack{
                                    Image( "sar")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)

                                    Text("5")
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundColor(.white.opacity(0.9))
                                }}

                            Spacer()
                        }
                        .padding()
                    )
                
                
                RoundedRectangle(cornerRadius: 15)
                    .fill(.black.gradient.opacity(0.2))
                    .frame(height: 150)
                    .overlay(
                        HStack(spacing: 15) {
                            Image( "lettuce")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.white)

                            VStack(alignment: .leading, spacing: 5) {
                                Text("Lattuce")
                                    .bold()
                                    .foregroundColor(primaryOrangeColor)
                                HStack{
                                    Image( "sar")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)

                                    Text("4")
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundColor(.white.opacity(0.9))
                                }}

                            Spacer()
                        }
                        .padding()
                    )
                
                
                RoundedRectangle(cornerRadius: 15)
                    .fill(.black.gradient.opacity(0.2))
                    .frame(height: 150)
                    .overlay(
                        HStack(spacing: 15) {
                            Image( "tomato")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.white)

                            VStack(alignment: .leading, spacing: 5) {
                                Text("1 Kg Tomato")
                                    .bold()
                                    .foregroundColor(primaryOrangeColor)
                                HStack{
                                    Image( "sar")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)

                                    Text("2")
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundColor(.white.opacity(0.9))
                                }}

                            Spacer()
                        }
                        .padding()
                    )
                
                
                RoundedRectangle(cornerRadius: 15)
                    .fill(.black.gradient.opacity(0.2))
                    .frame(height: 150)
                    .overlay(
                        HStack(spacing: 15) {
                            Image( "juice")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.white)

                            VStack(alignment: .leading, spacing: 5) {
                                Text("Juice")
                                    .bold()
                                    .foregroundColor(primaryOrangeColor)
                                HStack{
                                    Image( "sar")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)

                                    Text("3")
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundColor(.white.opacity(0.9))
                                }}

                            Spacer()
                        }
                        .padding()
                    )
                RoundedRectangle(cornerRadius: 15)
                    .fill(.black.gradient.opacity(0.2))
                    .frame(height: 150)
                    .overlay(
                        HStack(spacing: 15) {
                            Image( "apple")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.white)

                            VStack(alignment: .leading, spacing: 5) {
                                Text("1 Kg Apple")
                                    .bold()
                                    .foregroundColor(primaryOrangeColor)
                                HStack{
                                    Image( "sar")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)

                                    Text("3")
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundColor(.white.opacity(0.9))
                                }}

                            Spacer()
                        }
                        .padding()
                    )
                
                
                RoundedRectangle(cornerRadius: 15)
                    .fill(.black.gradient.opacity(0.2))
                    .frame(height: 150)
                    .overlay(
                        HStack(spacing: 15) {
                            Image( "toast")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.white)

                            VStack(alignment: .leading, spacing: 5) {
                                Text("Toast")
                                    .bold()
                                    .foregroundColor(primaryOrangeColor)
                                HStack{
                                    Image( "sar")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)

                                    Text("4")
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundColor(.white.opacity(0.9))
                                }}

                            Spacer()
                        }
                        .padding()
                    )
                
                
                RoundedRectangle(cornerRadius: 15)
                    .fill(.black.gradient.opacity(0.2))
                    .frame(height: 150)
                    .overlay(
                        HStack(spacing: 15) {
                            Image( "banana")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.white)

                            VStack(alignment: .leading, spacing: 5) {
                                Text("Banana")
                                    .bold()
                                    .foregroundColor(primaryOrangeColor)
                                HStack{
                                    Image( "sar")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)

                                    Text("2")
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundColor(.white.opacity(0.9))
                                }}

                            Spacer()
                        }
                        .padding()
                    )
                
                
                RoundedRectangle(cornerRadius: 15)
                    .fill(.black.gradient.opacity(0.2))
                    .frame(height: 150)
                    .overlay(
                        HStack(spacing: 15) {
                            Image( "milk")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.white)

                            VStack(alignment: .leading, spacing: 5) {
                                Text("Milk")
                                    .bold()
                                    .foregroundColor(primaryOrangeColor)
                                HStack{
                                    Image( "sar")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)

                                    Text("3")
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundColor(.white.opacity(0.9))
                                }}

                            Spacer()
                        }
                        .padding()
                    )
                RoundedRectangle(cornerRadius: 15)
                    .fill(.black.gradient.opacity(0.2))
                    .frame(height: 150)
                    .overlay(
                        HStack(spacing: 15) {
                            Image( "nivea")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.white)

                            VStack(alignment: .leading, spacing: 5) {
                                Text("Nivea")
                                    .bold()
                                    .foregroundColor(primaryOrangeColor)
                                HStack{
                                    Image( "sar")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)

                                    Text("12")
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundColor(.white.opacity(0.9))
                                }}

                            Spacer()
                        }
                        .padding()
                    )
                
                RoundedRectangle(cornerRadius: 15)
                    .fill(.black.gradient.opacity(0.2))
                    .frame(height: 150)
                    .overlay(
                        HStack(spacing: 15) {
                            Image( "yogurt")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.white)

                            VStack(alignment: .leading, spacing: 5) {
                                Text("Yogurt")
                                    .bold()
                                    .foregroundColor(primaryOrangeColor)
                                HStack{
                                    Image( "sar")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)

                                    Text("1")
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundColor(.white.opacity(0.9))
                                }}

                            Spacer()
                        }
                        .padding()


            )}
            .padding(15)
        }
        .scrollIndicators(.hidden)
    }
}


struct ScanItemsView: View {
    let color: Color
    @State private var showImagePicker = false
    @State private var showToast = false

    var body: some View {
        ZStack {
            VStack {
                Text("Scan receipt of product for more accurate analytics")
                    .foregroundColor(.white)
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .frame(width: 300, height: 60)
                    .padding(.bottom, 20)

                Button {
                    showImagePicker = true
                } label: {
                    Text("Scan Receipt")
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity, minHeight: 50)
                        .foregroundColor(.white)
                        .background(
                            LinearGradient(
                                colors: [primaryOrangeColor, primaryPurpleColor],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(12)
                }
                .padding(.horizontal)
                .sheet(isPresented: $showImagePicker) {
                    ImagePickerView(didUpload: $showToast)
                }
            }
            .padding()
            .background(primaryColor)

            // ✅ Toast Notification
            if showToast {
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Text("✅ Receipt uploaded successfully!")
                            .padding()
                            .background(Color.black.opacity(0.85))
                            .foregroundColor(.white)
                            .cornerRadius(10)
                        Spacer()
                    }
                    .padding(.bottom, 30)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                            withAnimation {
                                showToast = false
                            }
                        }
                    }
                }
                .animation(.easeInOut, value: showToast)
            }
        }
        .edgesIgnoringSafeArea(.bottom)
    }
}





struct ImagePickerView: View {
    let service = AtharService()

    @Environment(\.dismiss) private var dismiss

    @Binding var didUpload: Bool

    @State private var selectedItem: PhotosPickerItem? = nil
    @State private var selectedImage: Image? = nil
    

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Text("Pick a Receipt")
                    .font(.system(size: 24, weight: .bold))
                    .overlay(
                        LinearGradient(
                            colors: [primaryOrangeColor, primaryPurpleColor],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                        .mask(
                            Text("Pick a Receipt")
                                .font(.system(size: 24, weight: .bold))
                        )
                    )

                if let image = selectedImage {
                    image
                        .resizable()
                        .scaledToFit()
                        .frame(height: 200)
                        .cornerRadius(12)
                } else {
                    Rectangle()
                        .fill(Color.white.opacity(0.2))
                        .frame(height: 200)
                        .overlay(Text("No Image Selected").foregroundColor(.white.opacity(0.7)))
                        .cornerRadius(12)
                }

                PhotosPicker(
                    selection: $selectedItem,
                    matching: .images,
                    photoLibrary: .shared()
                ) {
                    Label(selectedImage == nil ? "Pick Image" : "Change Image", systemImage: "photo")
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(
                            LinearGradient(
                                colors: [primaryOrangeColor, primaryPurpleColor],
                                startPoint: .leading,
                                endPoint: .trailing
                            ))
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }

                Button("Upload Receipt For Analysis") {
                    didUpload = true

                    Task {
                        if let item = selectedItem,
                           let data = try? await item.loadTransferable(type: Data.self) {
                            service.sendImageToOCR(data: data) // Call the service with data
                        }
                        dismiss()
                    }
                }
                .disabled(selectedImage == nil)
                .padding()
                .frame(maxWidth: .infinity)
                .background(selectedImage == nil ? Color.gray.opacity(0.7) : primaryOrangeColor)
                .foregroundColor(.white)
                .cornerRadius(10)

                Spacer()
            }
            .padding()
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(primaryOrangeColor)
                }
            }        .background(primaryColor.ignoresSafeArea())

        }
        .onChange(of: selectedItem) { newItem in
            Task {
                if let data = try? await newItem?.loadTransferable(type: Data.self),
                   let uiImage = UIImage(data: data) {
                    selectedImage = Image(uiImage: uiImage)
                }
            }
        }
    }
}

// Toast

struct ToastModifier: ViewModifier {
    let message: String
    @Binding var isShowing: Bool
    let duration: TimeInterval

    func body(content: Content) -> some View {
        ZStack {
            content
            if isShowing {
                VStack {
                    Spacer()
                    Text(message)
                        .padding()
                        .background(Color.black.opacity(0.8))
                        .foregroundColor(.white)
                        .cornerRadius(10)
                        .padding(.bottom, 40)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
                .onAppear {
                    DispatchQueue.main.asyncAfter(deadline: .now() + duration) {
                        withAnimation {
                            isShowing = false
                        }
                    }
                }
            }
        }
        .animation(.easeInOut, value: isShowing)
    }
}

extension View {
    func toast(message: String, isShowing: Binding<Bool>, duration: TimeInterval = 2.0) -> some View {
        self.modifier(ToastModifier(message: message, isShowing: isShowing, duration: duration))
    }
}



#Preview {
    TipsView()
}

