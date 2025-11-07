//
//  MainTabBarView.swift
//  Muscle
//
//  Created by abdallah negm on 27/11/2024.
//


//import SwiftUI
//
//struct MainTabBarView: View {
//    @State private var selectedTab: Int = 0
//
//    var body: some View {
//        TabView(selection: $selectedTab) {
//            // التبويب الأول - الصفحة الرئيسية
//            NavigationStack {
//                HomeView() // HomeView is now part of the tab bar
//            }
//            .tabItem {
//                VStack {
//                    Image(systemName: "house.fill")
//                    Text("Home")
//                }
//            }
//            .tag(0)
//
//            // التبويب الثاني - TimerView
////            NavigationStack {
////                StopwatchView()
////            }
////            .tabItem {
////                VStack {
////                    Image(systemName: "stopwatch.fill")
////                    Text("Stop Watch")
////                }
////            }
////            .tag(1)
//
//            // التبويب الثالث - MyMoney
//            NavigationStack {
//                SalaryView()
//            }
//            .tabItem {
//                VStack {
//                    Image(systemName: "timer")
//                    Text("MyMoney")
//                }
//            }
//            .tag(2)
//
//            // التبويب الرابع - ToDo
//            NavigationStack {
//                ToDoView() // عرض صفحة ToDo
//            }
//            .tabItem {
//                VStack {
//                    Image(systemName: "checkmark.circle.fill")
//                    Text("ToDo")
//                }
//            }
//            .tag(3)
//            
//            // التبويب الخامس - LoginView (أيقونة البروفايل)
//            NavigationStack {
//                LoginView() 
//            }
//            .tabItem {
//                VStack {
//                    Image(systemName: "person.circle.fill")
//                    Text("Profile")
//                }
//            }
//            .tag(4)
//        }
//        .onAppear {
//            // تغيير خلفية شريط التبويبات إلى الأسود
//            UITabBar.appearance().backgroundColor = .systemGray
//
//            // تعيين لون الأيقونات والنصوص في شريط التبويبات إلى الأسود بشكل افتراضي
//            UITabBar.appearance().unselectedItemTintColor = .black
//
//            // تعيين لون الأيقونات والنصوص في شريط التبويبات إلى البرتقالي عند التحديد
//            UITabBar.appearance().tintColor = .orange
//        }
//        .accentColor(.orange) // تغيير اللون عند تحديد التبويب إلى البرتقالي
//    }
//}
//
//struct MainTabBarView_Previews: PreviewProvider {
//    static var previews: some View {
//        MainTabBarView()
//    }
//}



import SwiftUI

struct MainTabBarView: View {
    @State private var selectedTab: Int = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            // التبويب الأول - الصفحة الرئيسية
            NavigationStack {
                HomeView()
            }
            .tabItem {
                VStack {
                    Image(systemName: "house.fill")
                    Text("الرئيسية")
                }
            }
            .tag(0)

            // التبويب الثاني - المرتب
            NavigationStack {
                SalaryView()
            }
            .tabItem {
                VStack {
                    Image(systemName: "dollarsign.circle.fill")
                    Text("مرتبي")
                }
            }
            .tag(1)

            // التبويب الثالث - المهام
            NavigationStack {
                ToDoView()
            }
            .tabItem {
                VStack {
                    Image(systemName: "checklist")
                    Text("الفواتير")
                }
            }
            .tag(2)
            
            // التبويب الرابع - الإشعارات
            NavigationStack {
                NotificationsView()
            }
            .tabItem {
                VStack {
                    Image(systemName: "bell.fill")
                    Text("الإشعارات")
                }
            }
            .tag(3)
            
            // التبويب الخامس - البروفايل
            NavigationStack {
                LoginView()
            }
            .tabItem {
                VStack {
                    Image(systemName: "person.circle.fill")
                    Text("حسابي")
                }
            }
            .tag(4)
        }
        .onAppear {
            // تحسين مظهر شريط التبويبات
            let appearance = UITabBarAppearance()
            appearance.configureWithOpaqueBackground()
            appearance.backgroundColor = .systemGray6
            
            UITabBar.appearance().standardAppearance = appearance
            UITabBar.appearance().scrollEdgeAppearance = appearance
            
            // تعيين الألوان
            UITabBar.appearance().unselectedItemTintColor = .black
            UITabBar.appearance().tintColor = .orange
        }
        .accentColor(.orange)
    }
}

struct MainTabBarView_Previews: PreviewProvider {
    static var previews: some View {
        MainTabBarView()
    }
}
