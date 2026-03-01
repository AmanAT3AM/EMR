import SwiftUI


struct HomeView: View {
    
    @Binding var showMenu: Bool
    
    var body: some View {
        
        ZStack {
            
            Color(.systemGroupedBackground)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                HeaderView(showMenu: $showMenu, title: "Dashboard")
                
                Spacer()
                VStack(spacing: 20) {
                    
                    Text("Sign-Up")
                        .font(.title.bold())
                        .foregroundColor(.black)
                    
                    Button {
                        print("Signup tapped")
                    } label: {
                        Text("Sign Up")
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.gray.opacity(0.7))
                            .cornerRadius(10)
                    }
                    
                    NavigationLink {
                        Text("Login Screen")
                    } label: {
                        HStack {
                            Text("Already have an account?")
                                .foregroundStyle(.black.opacity(0.6))
                            
                            Text("Login")
                                .foregroundStyle(.black)
                                .fontWeight(.medium)
                        }
                    }
                }
                .padding(25)
                .frame(maxWidth: 350)
                .background(.ultraThinMaterial)
                .cornerRadius(20)
                .shadow(radius: 20)
                
                Spacer()
            }
            
//             MARK: - Side Menu Overlay
            if showMenu {
                SideMenuView(showMenu: $showMenu)
                    .padding(.leading, 20)
                    .transition(.move(edge: .leading))
                    .transition(.move(edge: .leading))
                    .zIndex(1)   // Important
            }
        }
                
                Spacer()
                
                

            }
        }

//struct HomeView: View {
//    
//    @State private var showMenu = false
//    
//    var body: some View {
//        ZStack {
//            
//            // MARK: - Background
//            Image("tmhenter12")
//                .resizable()
//                .scaledToFill()
//                .ignoresSafeArea()
//                .blur(radius: 1)
//            
//            // MARK: - Main Content
//            VStack(spacing: 0) {
//                
//                // Header
//                HeaderView(showMenu: $showMenu, title: "Dashboard")
//    
//                
//                Spacer()
//                
//                // Signup Card
//                VStack(spacing: 20) {
//                    
//                    Text("Sign-Up")
//                        .font(.title.bold())
//                        .foregroundColor(.black)
//                    
//                    Button {
//                        print("Signup tapped")
//                    } label: {
//                        Text("Sign Up")
//                            .foregroundColor(.white)
//                            .frame(maxWidth: .infinity)
//                            .padding()
//                            .background(Color.gray.opacity(0.7))
//                            .cornerRadius(10)
//                    }
//                    
//                    NavigationLink {
//                        Text("Login Screen")
//                    } label: {
//                        HStack {
//                            Text("Already have an account?")
//                                .foregroundStyle(.black.opacity(0.6))
//                            
//                            Text("Login")
//                                .foregroundStyle(.black)
//                                .fontWeight(.medium)
//                        }
//                    }
//                }
//                .padding(25)
//                .frame(maxWidth: 350)
//                .background(.ultraThinMaterial)
//                .cornerRadius(20)
//                .shadow(radius: 20)
//                
//                Spacer()
//            }
//            
////             MARK: - Side Menu Overlay
//            if showMenu {
//                SideMenuView(showMenu: $showMenu)
//                    .padding(.leading, 20)
//                    .transition(.move(edge: .leading))
//                    .transition(.move(edge: .leading))
//                    .zIndex(1)   // Important
//            }
//        }
//    }
//}

#Preview {
    HomeView(showMenu: .constant(false))
}


//705c5f
//#2d63e3
//#ce4641
