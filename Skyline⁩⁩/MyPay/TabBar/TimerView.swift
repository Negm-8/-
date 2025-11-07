


//import SwiftUI
//
//struct SalaryView: View {
//    @State private var totalSalary: Double = 0
//    @State private var remainingSalary: Double = 0
//    @State private var salaryInput: String = ""
//    @State private var deductionInput: String = ""
//    @State private var showSalaryInput = false
//    @State private var showDeductionInput = false
//    
//    var body: some View {
//        VStack {
//            Spacer()
//            
//            // الدائرة المتحركة
//            ZStack {
//                Circle()
//                    .stroke(lineWidth: 20)
//                    .opacity(0.3)
//                    .foregroundColor(.gray)
//
//                Circle()
//                    .trim(from: 0.0, to: progress)
//                    .stroke(
//                        AngularGradient(
//                            gradient: Gradient(colors: [Color.green, Color.orange, Color.red]),
//                            center: .center
//                        ),
//                        style: StrokeStyle(lineWidth: 20, lineCap: .round)
//                    )
//                    .rotationEffect(.degrees(-90))
//                    .animation(.easeInOut, value: progress)
//
//                VStack {
//                    Text("المتبقي")
//                        .foregroundColor(.white.opacity(0.7))
//                        .font(.caption)
//                    Text("\(Int(remainingSalary)) EGP")
//                        .font(.system(size: 40, weight: .bold, design: .rounded))
//                        .foregroundColor(.white)
//
//                    Text("\(Int(progress * 100))%")
//                        .font(.headline)
//                        .foregroundColor(.white.opacity(0.8))
//                }
//            }
//            .frame(width: 250, height: 250)
//            .padding(.bottom, 50)
//
//            Spacer()
//
//            // صف الأزرار العلوي (الإضافة والخصم)
//            HStack(spacing: 15) {
//                // زر الإضافة
//                Button(action: {
//                    showSalaryInput = true
//                }) {
//                    HStack {
//                        Image(systemName: "plus")
//                            .font(.system(size: 20, weight: .bold))
//                        Text("إضافة")
//                    }
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(Color.blue)
//                    .foregroundColor(.white)
//                    .cornerRadius(10)
//                }
//                .sheet(isPresented: $showSalaryInput) {
//                    salaryInputView
//                }
//                
//                // زر الخصم
//                Button(action: {
//                    showDeductionInput = true
//                }) {
//                    HStack {
//                        Image(systemName: "minus")
//                            .font(.system(size: 20, weight: .bold))
//                        Text("خصم")
//                    }
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(Color.red)
//                    .foregroundColor(.white)
//                    .cornerRadius(10)
//                }
//                .disabled(remainingSalary <= 0)
//                .sheet(isPresented: $showDeductionInput) {
//                    deductionInputView
//                }
//            }
//            .padding(.horizontal)
//            
//            // صف الأزرار السفلي (الإعادة والزر الإضافي)
//            HStack(spacing: 15) {
//                // زر الإعادة
//                Button(action: {
//                    resetSalary()
//                }) {
//                    HStack {
//                        Image(systemName: "arrow.clockwise")
//                            .font(.system(size: 20, weight: .bold))
//                        Text("إعادة")
//                    }
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(Color.gray)
//                    .foregroundColor(.white)
//                    .cornerRadius(10)
//                }
//                
//                // زر إضافي (يمكنك تعديله حسب احتياجك)
////                Button(action: {
////                    // يمكنك إضافة أي وظيفة تريدها هنا
////                }) {
////                    HStack {
////                        Image(systemName: "ellipsis")
////                            .font(.system(size: 20, weight: .bold))
////                        Text("المزيد")
////                    }
////                    .frame(maxWidth: .infinity)
////                    .padding()
////                    .background(Color.purple)
////                    .foregroundColor(.white)
////                    .cornerRadius(10)
////                }
//            }
//            .padding(.horizontal)
//            .padding(.top, 10)
//            
//            Spacer()
//        }
//        .frame(maxWidth: .infinity, maxHeight: .infinity)
//        .background(
//            LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
//                .edgesIgnoringSafeArea(.all)
//        )
//    }
//    
//    // واجهة إدخال الراتب
//    private var salaryInputView: some View {
//        VStack(spacing: 20) {
//            Text("إدخال الراتب")
//                .font(.title)
//                .padding()
//            
//            TextField("المبلغ بالجنيه", text: $salaryInput)
//                .keyboardType(.numberPad)
//                .padding()
//                .background(Color(.systemGray6))
//                .cornerRadius(10)
//                .padding(.horizontal)
//            
//            Button("حفظ") {
//                if let amount = Double(salaryInput) {
//                    totalSalary = amount
//                    remainingSalary = amount
//                    salaryInput = ""
//                    showSalaryInput = false
//                }
//            }
//            .padding()
//            .frame(maxWidth: .infinity)
//            .background(Color.blue)
//            .foregroundColor(.white)
//            .cornerRadius(10)
//            .padding(.horizontal)
//            
//            Spacer()
//        }
//        .padding()
//        .presentationDetents([.medium])
//    }
//    
//    // واجهة إدخال الخصم
//    private var deductionInputView: some View {
//        VStack(spacing: 20) {
//            Text("إدخال مبلغ الخصم")
//                .font(.title)
//                .padding()
//            
//            TextField("المبلغ بالجنيه", text: $deductionInput)
//                .keyboardType(.numberPad)
//                .padding()
//                .background(Color(.systemGray6))
//                .cornerRadius(10)
//                .padding(.horizontal)
//            
//            Button("خصم") {
//                if let amount = Double(deductionInput) {
//                    deduct(amount: amount)
//                    deductionInput = ""
//                    showDeductionInput = false
//                }
//            }
//            .padding()
//            .frame(maxWidth: .infinity)
//            .background(Color.red)
//            .foregroundColor(.white)
//            .cornerRadius(10)
//            .padding(.horizontal)
//            
//            Spacer()
//        }
//        .padding()
//        .presentationDetents([.medium])
//    }
//
//    // نسبة الراتب المتبقي
//    var progress: CGFloat {
//        guard totalSalary > 0 else { return 0 }
//        return CGFloat(remainingSalary / totalSalary)
//    }
//
//    // خصم جزء من الراتب
//    func deduct(amount: Double) {
//        withAnimation {
//            remainingSalary = max(remainingSalary - amount, 0)
//        }
//    }
//    
//    // إعادة تعيين الراتب
//    func resetSalary() {
//        withAnimation {
//            totalSalary = 0
//            remainingSalary = 0
//        }
//    }
//}
//
//struct SalaryView_Previews: PreviewProvider {
//    static var previews: some View {
//        SalaryView()
//    }
//}













//import SwiftUI
//import VisionKit
//import PhotosUI
//
//struct SalaryView: View {
//    @State private var totalSalary: Double = 0
//    @State private var remainingSalary: Double = 0
//    @State private var salaryInput: String = ""
//    @State private var deductionInput: String = ""
//    @State private var showSalaryInput = false
//    @State private var showDeductionInput = false
//    @State private var showScanner = false
//    @State private var scannedAmount: Double = 0
//    @State private var scannedImage: UIImage?
//    @State private var showScannedResult = false
//    @State private var scannedText: String = ""
//    
//    var body: some View {
//        VStack {
//            Spacer()
//            
//            // الدائرة المتحركة
//            ZStack {
//                Circle()
//                    .stroke(lineWidth: 20)
//                    .opacity(0.3)
//                    .foregroundColor(.gray)
//
//                Circle()
//                    .trim(from: 0.0, to: progress)
//                    .stroke(
//                        AngularGradient(
//                            gradient: Gradient(colors: [Color.green, Color.orange, Color.red]),
//                            center: .center
//                        ),
//                        style: StrokeStyle(lineWidth: 20, lineCap: .round)
//                    )
//                    .rotationEffect(.degrees(-90))
//                    .animation(.easeInOut, value: progress)
//
//                VStack {
//                    Text("المتبقي")
//                        .foregroundColor(.white.opacity(0.7))
//                        .font(.caption)
//                    Text("\(Int(remainingSalary)) EGP")
//                        .font(.system(size: 40, weight: .bold, design: .rounded))
//                        .foregroundColor(.white)
//
//                    Text("\(Int(progress * 100))%")
//                        .font(.headline)
//                        .foregroundColor(.white.opacity(0.8))
//                }
//            }
//            .frame(width: 250, height: 250)
//            .padding(.bottom, 50)
//
//            Spacer()
//
//            // صف الأزرار العلوي
//            HStack(spacing: 15) {
//                // زر الإضافة
//                Button(action: {
//                    showSalaryInput = true
//                }) {
//                    HStack {
//                        Image(systemName: "plus")
//                            .font(.system(size: 20, weight: .bold))
//                        Text("إضافة")
//                    }
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(Color.blue)
//                    .foregroundColor(.white)
//                    .cornerRadius(10)
//                }
//                .sheet(isPresented: $showSalaryInput) {
//                    salaryInputView
//                }
//                
//                // زر مسح الفاتورة
//                Button(action: {
//                    showScanner = true
//                }) {
//                    HStack {
//                        Image(systemName: "camera.viewfinder")
//                            .font(.system(size: 20, weight: .bold))
//                        Text("مسح فاتورة")
//                    }
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(Color.purple)
//                    .foregroundColor(.white)
//                    .cornerRadius(10)
//                }
//                .disabled(remainingSalary <= 0)
//                .sheet(isPresented: $showScanner) {
//                    ScannerView(scannedAmount: $scannedAmount,
//                              scannedImage: $scannedImage,
//                              scannedText: $scannedText,
//                              showScanner: $showScanner,
//                              showResult: $showScannedResult)
//                }
//            }
//            .padding(.horizontal)
//            
//            // صف الأزرار السفلي
//            HStack(spacing: 15) {
//                // زر الخصم اليدوي
//                Button(action: {
//                    showDeductionInput = true
//                }) {
//                    HStack {
//                        Image(systemName: "minus")
//                            .font(.system(size: 20, weight: .bold))
//                        Text("خصم")
//                    }
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(Color.red)
//                    .foregroundColor(.white)
//                    .cornerRadius(10)
//                }
//                .disabled(remainingSalary <= 0)
//                .sheet(isPresented: $showDeductionInput) {
//                    deductionInputView
//                }
//                
//                // زر الإعادة
//                Button(action: {
//                    resetSalary()
//                }) {
//                    HStack {
//                        Image(systemName: "arrow.clockwise")
//                            .font(.system(size: 20, weight: .bold))
//                        Text("إعادة")
//                    }
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(Color.gray)
//                    .foregroundColor(.white)
//                    .cornerRadius(10)
//                }
//            }
//            .padding(.horizontal)
//            .padding(.top, 10)
//            
//            Spacer()
//        }
//        .sheet(isPresented: $showScannedResult) {
//            ScannedResultView(
//                scannedAmount: $scannedAmount,
//                scannedImage: $scannedImage,
//                scannedText: $scannedText,
//                showResult: $showScannedResult,
//                onConfirm: { amount in
//                    deduct(amount: amount)
//                }
//            )
//        }
//        .frame(maxWidth: .infinity, maxHeight: .infinity)
//        .background(
//            LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
//                .edgesIgnoringSafeArea(.all)
//        )
//    }
//    
//    // واجهة إدخال الراتب
//    private var salaryInputView: some View {
//        VStack(spacing: 20) {
//            Text("إدخال الراتب")
//                .font(.title)
//                .foregroundColor(.white)
//                .padding()
//            
//            TextField("المبلغ بالجنيه", text: $salaryInput)
//                .keyboardType(.numberPad)
//                .padding()
//                .background(Color(.systemGray6))
//                .cornerRadius(10)
//                .padding(.horizontal)
//            
//            Button("حفظ") {
//                if let amount = Double(salaryInput) {
//                    totalSalary = amount
//                    remainingSalary = amount
//                    salaryInput = ""
//                    showSalaryInput = false
//                }
//            }
//            .padding()
//            .frame(maxWidth: .infinity)
//            .background(Color.blue)
//            .foregroundColor(.white)
//            .cornerRadius(10)
//            .padding(.horizontal)
//            
//            Spacer()
//        }
//        .padding()
//        .background(
//            LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
//        )
//        .presentationDetents([.medium])
//    }
//    
//    // واجهة إدخال الخصم
//    private var deductionInputView: some View {
//        VStack(spacing: 20) {
//            Text("إدخال مبلغ الخصم")
//                .font(.title)
//                .foregroundColor(.white)
//                .padding()
//            
//            TextField("المبلغ بالجنيه", text: $deductionInput)
//                .keyboardType(.numberPad)
//                .padding()
//                .background(Color(.systemGray6))
//                .cornerRadius(10)
//                .padding(.horizontal)
//            
//            Button("خصم") {
//                if let amount = Double(deductionInput) {
//                    deduct(amount: amount)
//                    deductionInput = ""
//                    showDeductionInput = false
//                }
//            }
//            .padding()
//            .frame(maxWidth: .infinity)
//            .background(Color.red)
//            .foregroundColor(.white)
//            .cornerRadius(10)
//            .padding(.horizontal)
//            
//            Spacer()
//        }
//        .padding()
//        .background(
//            LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
//        )
//        .presentationDetents([.medium])
//    }
//
//    // نسبة الراتب المتبقي
//    var progress: CGFloat {
//        guard totalSalary > 0 else { return 0 }
//        return CGFloat(remainingSalary / totalSalary)
//    }
//
//    // خصم جزء من الراتب
//    func deduct(amount: Double) {
//        withAnimation {
//            remainingSalary = max(remainingSalary - amount, 0)
//        }
//    }
//    
//    // إعادة تعيين الراتب
//    func resetSalary() {
//        withAnimation {
//            totalSalary = 0
//            remainingSalary = 0
//        }
//    }
//}
//
//// شاشة المسح الضوئي
//struct ScannerView: UIViewControllerRepresentable {
//    @Binding var scannedAmount: Double
//    @Binding var scannedImage: UIImage?
//    @Binding var scannedText: String
//    @Binding var showScanner: Bool
//    @Binding var showResult: Bool
//    
//    func makeUIViewController(context: Context) -> VNDocumentCameraViewController {
//        let scannerViewController = VNDocumentCameraViewController()
//        scannerViewController.delegate = context.coordinator
//        return scannerViewController
//    }
//    
//    func updateUIViewController(_ uiViewController: VNDocumentCameraViewController, context: Context) {}
//    
//    func makeCoordinator() -> Coordinator {
//        Coordinator(self)
//    }
//    
//    class Coordinator: NSObject, VNDocumentCameraViewControllerDelegate {
//        let parent: ScannerView
//        
//        init(_ parent: ScannerView) {
//            self.parent = parent
//        }
//        
//        func documentCameraViewController(_ controller: VNDocumentCameraViewController, didFinishWith scan: VNDocumentCameraScan) {
//            // معالجة الصور الممسوحة
//            if scan.pageCount > 0 {
//                let image = scan.imageOfPage(at: 0)
//                parent.scannedImage = image
//                processScannedImage(image)
//            }
//            
//            parent.showScanner = false
//        }
//        
//        func documentCameraViewControllerDidCancel(_ controller: VNDocumentCameraViewController) {
//            parent.showScanner = false
//        }
//        
//        func documentCameraViewController(_ controller: VNDocumentCameraViewController, didFailWithError error: Error) {
//            print("Scanner error: \(error.localizedDescription)")
//            parent.showScanner = false
//        }
//        
//        private func processScannedImage(_ image: UIImage) {
//            // هنا يمكنك إضافة معالجة الذكاء الاصطناعي لاستخراج المبلغ
//            // في الوقت الحالي، سنستخدم قيمة عشوائية للتوضيح
//            let randomAmount = Double.random(in: 10...500)
//            parent.scannedAmount = randomAmount
//            parent.scannedText = "تم مسح الفاتورة - المبلغ: \(Int(randomAmount)) جنيه"
//            parent.showResult = true
//        }
//    }
//}
//
//// شاشة عرض نتيجة المسح
//struct ScannedResultView: View {
//    @Binding var scannedAmount: Double
//    @Binding var scannedImage: UIImage?
//    @Binding var scannedText: String
//    @Binding var showResult: Bool
//    var onConfirm: (Double) -> Void
//    
//    var body: some View {
//        VStack(spacing: 20) {
//            Text("نتيجة المسح")
//                .font(.title)
//                .foregroundColor(.white)
//                .padding()
//            
//            if let image = scannedImage {
//                Image(uiImage: image)
//                    .resizable()
//                    .scaledToFit()
//                    .frame(height: 200)
//                    .cornerRadius(10)
//                    .padding(.horizontal)
//            }
//            
//            Text(scannedText)
//                .foregroundColor(.white)
//                .multilineTextAlignment(.center)
//                .padding(.horizontal)
//            
//            Text("المبلغ المستخرج: \(Int(scannedAmount)) جنيه")
//                .font(.title2)
//                .foregroundColor(.orange)
//                .padding()
//            
//            HStack(spacing: 20) {
//                Button("إلغاء") {
//                    showResult = false
//                }
//                .padding()
//                .frame(maxWidth: .infinity)
//                .background(Color.gray)
//                .foregroundColor(.white)
//                .cornerRadius(10)
//                
//                Button("تأكيد الخصم") {
//                    onConfirm(scannedAmount)
//                    showResult = false
//                }
//                .padding()
//                .frame(maxWidth: .infinity)
//                .background(Color.orange)
//                .foregroundColor(.white)
//                .cornerRadius(10)
//            }
//            .padding(.horizontal)
//            
//            Spacer()
//        }
//        .padding()
//        .background(
//            LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
//        )
//        .presentationDetents([.medium])
//    }
//}
//
//struct SalaryView_Previews: PreviewProvider {
//    static var previews: some View {
//        SalaryView()
//    }
//}





import SwiftUI
import VisionKit
import Vision
import PhotosUI

struct SalaryView: View {
    @State private var totalSalary: Double = 0
    @State private var remainingSalary: Double = 0
    @State private var salaryInput: String = ""
    @State private var deductionInput: String = ""
    @State private var showSalaryInput = false
    @State private var showDeductionInput = false
    @State private var showScanner = false
    @State private var scannedAmount: Double = 0
    @State private var scannedImage: UIImage?
    @State private var showScannedResult = false
    @State private var scannedText: String = ""
    @State private var isLoading = false
    @State private var errorMessage: String?
    
    var body: some View {
        VStack {
            Spacer()
            
            // الدائرة المتحركة
            ZStack {
                Circle()
                    .stroke(lineWidth: 20)
                    .opacity(0.3)
                    .foregroundColor(.gray)

                Circle()
                    .trim(from: 0.0, to: progress)
                    .stroke(
                        AngularGradient(
                            gradient: Gradient(colors: [Color.green, Color.orange, Color.red]),
                            center: .center
                        ),
                        style: StrokeStyle(lineWidth: 20, lineCap: .round)
                    )
                    .rotationEffect(.degrees(-90))
                    .animation(.easeInOut, value: progress)

                VStack {
                    Text("المتبقي")
                        .foregroundColor(.white.opacity(0.7))
                        .font(.caption)
                    Text("\(Int(remainingSalary)) EGP")
                        .font(.system(size: 40, weight: .bold, design: .rounded))
                        .foregroundColor(.white)

                    Text("\(Int(progress * 100))%")
                        .font(.headline)
                        .foregroundColor(.white.opacity(0.8))
                }
            }
            .frame(width: 250, height: 250)
            .padding(.bottom, 50)

            Spacer()

            // صف الأزرار العلوي
            HStack(spacing: 15) {
                // زر الإضافة
                Button(action: {
                    showSalaryInput = true
                }) {
                    HStack {
                        Image(systemName: "plus")
                            .font(.system(size: 20, weight: .bold))
                        Text("إضافة")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
                .sheet(isPresented: $showSalaryInput) {
                    salaryInputView
                }
                
                // زر مسح الفاتورة
                Button(action: {
                    showScanner = true
                }) {
                    HStack {
                        if isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                .scaleEffect(0.8)
                        } else {
                            Image(systemName: "camera.viewfinder")
                                .font(.system(size: 20, weight: .bold))
                        }
                        Text("مسح فاتورة")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(remainingSalary <= 0 ? Color.gray : Color.purple)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
                .disabled(remainingSalary <= 0 || isLoading)
                .sheet(isPresented: $showScanner) {
                    ScannerView(
                        scannedAmount: $scannedAmount,
                        scannedImage: $scannedImage,
                        scannedText: $scannedText,
                        showScanner: $showScanner,
                        showResult: $showScannedResult,
                        isLoading: $isLoading,
                        errorMessage: $errorMessage
                    )
                }
            }
            .padding(.horizontal)
            
            // صف الأزرار السفلي
            HStack(spacing: 15) {
                // زر الخصم اليدوي
                Button(action: {
                    showDeductionInput = true
                }) {
                    HStack {
                        Image(systemName: "minus")
                            .font(.system(size: 20, weight: .bold))
                        Text("خصم")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(remainingSalary <= 0 ? Color.gray : Color.red)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
                .disabled(remainingSalary <= 0)
                .sheet(isPresented: $showDeductionInput) {
                    deductionInputView
                }
                
                // زر الإعادة
                Button(action: {
                    resetSalary()
                }) {
                    HStack {
                        Image(systemName: "arrow.clockwise")
                            .font(.system(size: 20, weight: .bold))
                        Text("إعادة")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.gray)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
            }
            .padding(.horizontal)
            .padding(.top, 10)
            
            if let error = errorMessage {
                Text(error)
                    .foregroundColor(.red)
                    .padding()
            }
            
            Spacer()
        }
        .sheet(isPresented: $showScannedResult) {
            ScannedResultView(
                scannedAmount: $scannedAmount,
                scannedImage: $scannedImage,
                scannedText: $scannedText,
                showResult: $showScannedResult,
                onConfirm: { amount in
                    deduct(amount: amount)
                }
            )
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
                .edgesIgnoringSafeArea(.all)
        )
    }
    
    // واجهة إدخال الراتب
    private var salaryInputView: some View {
        VStack(spacing: 20) {
            Text("إدخال الراتب")
                .font(.title)
                .foregroundColor(.white)
                .padding()
            
            TextField("المبلغ بالجنيه", text: $salaryInput)
                .keyboardType(.decimalPad)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .padding(.horizontal)
            
            Button("حفظ") {
                if let amount = Double(salaryInput) {
                    totalSalary = amount
                    remainingSalary = amount
                    salaryInput = ""
                    showSalaryInput = false
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            .padding(.horizontal)
            
            Spacer()
        }
        .padding()
        .background(
            LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
        )
        .presentationDetents([.medium])
    }
    
    // واجهة إدخال الخصم
    private var deductionInputView: some View {
        VStack(spacing: 20) {
            Text("إدخال مبلغ الخصم")
                .font(.title)
                .foregroundColor(.white)
                .padding()
            
            TextField("المبلغ بالجنيه", text: $deductionInput)
                .keyboardType(.decimalPad)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .padding(.horizontal)
            
            Button("خصم") {
                if let amount = Double(deductionInput) {
                    deduct(amount: amount)
                    deductionInput = ""
                    showDeductionInput = false
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.red)
            .foregroundColor(.white)
            .cornerRadius(10)
            .padding(.horizontal)
            
            Spacer()
        }
        .padding()
        .background(
            LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
        )
        .presentationDetents([.medium])
    }

    // نسبة الراتب المتبقي
    var progress: CGFloat {
        guard totalSalary > 0 else { return 0 }
        return CGFloat(remainingSalary / totalSalary)
    }

    // خصم جزء من الراتب
    func deduct(amount: Double) {
        withAnimation {
            remainingSalary = max(remainingSalary - amount, 0)
        }
    }
    
    // إعادة تعيين الراتب
    func resetSalary() {
        withAnimation {
            totalSalary = 0
            remainingSalary = 0
            errorMessage = nil
        }
    }
}

// شاشة المسح الضوئي
struct ScannerView: UIViewControllerRepresentable {
    @Binding var scannedAmount: Double
    @Binding var scannedImage: UIImage?
    @Binding var scannedText: String
    @Binding var showScanner: Bool
    @Binding var showResult: Bool
    @Binding var isLoading: Bool
    @Binding var errorMessage: String?
    
    func makeUIViewController(context: Context) -> VNDocumentCameraViewController {
        let scannerViewController = VNDocumentCameraViewController()
        scannerViewController.delegate = context.coordinator
        return scannerViewController
    }
    
    func updateUIViewController(_ uiViewController: VNDocumentCameraViewController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, VNDocumentCameraViewControllerDelegate {
        let parent: ScannerView
        
        init(_ parent: ScannerView) {
            self.parent = parent
        }
        
        func documentCameraViewController(_ controller: VNDocumentCameraViewController, didFinishWith scan: VNDocumentCameraScan) {
            parent.isLoading = true
            parent.errorMessage = nil
            
            // معالجة الصور الممسوحة
            if scan.pageCount > 0 {
                let image = scan.imageOfPage(at: 0)
                parent.scannedImage = image
                processScannedImage(image)
            }
        }
        
        func documentCameraViewControllerDidCancel(_ controller: VNDocumentCameraViewController) {
            parent.showScanner = false
            parent.isLoading = false
        }
        
        func documentCameraViewController(_ controller: VNDocumentCameraViewController, didFailWithError error: Error) {
            print("Scanner error: \(error.localizedDescription)")
            parent.errorMessage = "خطأ في المسح: \(error.localizedDescription)"
            parent.showScanner = false
            parent.isLoading = false
        }
        
        private func processScannedImage(_ image: UIImage) {
            // استخدام Vision Framework لتحليل النص
            guard let cgImage = image.cgImage else {
                parent.errorMessage = "لا يمكن معالجة الصورة"
                parent.isLoading = false
                return
            }
            
            let request = VNRecognizeTextRequest { [weak self] request, error in
                guard let self = self else { return }
                
                DispatchQueue.main.async {
                    self.parent.isLoading = false
                    
                    if let error = error {
                        self.parent.errorMessage = "خطأ في التعرف على النص: \(error.localizedDescription)"
                        return
                    }
                    
                    guard let observations = request.results as? [VNRecognizedTextObservation] else {
                        self.parent.errorMessage = "لم يتم العثور على نص في الصورة"
                        return
                    }
                    
                    let extractedText = observations.compactMap { observation in
                        observation.topCandidates(1).first?.string
                    }.joined(separator: " ")
                    
                    self.parent.scannedText = extractedText
                    
                    // البحث عن المبلغ في النص المستخرج
                    if let amount = self.extractAmountFromText(extractedText) {
                        self.parent.scannedAmount = amount
                        self.parent.showResult = true
                    } else {
                        self.parent.errorMessage = "لم يتم العثور على مبلغ في الفاتورة"
                        self.parent.scannedAmount = 0
                        self.parent.showResult = true
                    }
                }
            }
            
            // تحسين إعدادات التعرف على النص للفواتير
            request.recognitionLevel = .accurate
            request.usesLanguageCorrection = true
            request.recognitionLanguages = ["ar", "en"] // العربية والإنجليزية
            
            let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
            
            DispatchQueue.global(qos: .userInitiated).async {
                do {
                    try handler.perform([request])
                } catch {
                    DispatchQueue.main.async {
                        self.parent.isLoading = false
                        self.parent.errorMessage = "خطأ في معالجة الصورة: \(error.localizedDescription)"
                    }
                }
            }
        }
        
        private func extractAmountFromText(_ text: String) -> Double? {
            // أنماط للبحث عن المبالغ في النص
            let patterns = [
                // البحث عن أرقام مع كلمة جنيه أو EGP
                "([٠-٩0-9]+[.,]?[٠-٩0-9]*)\\s*(جنيه|EGP|ج|£|L.E|LE)",
                // البحث عن كلمة total أو إجمالي متبوعة برقم
                "(Total|TOTAL|total|إجمالي|الإجمالي|المجموع)\\s*:?\\s*([٠-٩0-9]+[.,]?[٠-٩0-9]*)",
                // البحث عن أرقام كبيرة (أكثر من 10)
                "\\b([١-٩1-9][٠-٩0-9]{2,}|[٢-٩2-9][٠-٩0-9]\\d?)\\b"
            ]
            
            for pattern in patterns {
                if let regex = try? NSRegularExpression(pattern: pattern),
                   let match = regex.firstMatch(in: text, range: NSRange(text.startIndex..., in: text)) {
                    
                    var amountString: String?
                    
                    // استخراج الرقم من المجموعة المناسبة
                    if match.numberOfRanges > 2 {
                        // للمطابقات التي تحتوي على مجموعات متعددة
                        for rangeIndex in 1..<match.numberOfRanges {
                            let range = match.range(at: rangeIndex)
                            if range.location != NSNotFound,
                               let swiftRange = Range(range, in: text) {
                                let candidate = String(text[swiftRange])
                                if Double(candidate) != nil {
                                    amountString = candidate
                                    break
                                }
                            }
                        }
                    } else {
                        // للمطابقات البسيطة
                        let range = match.range(at: 1)
                        if range.location != NSNotFound,
                           let swiftRange = Range(range, in: text) {
                            amountString = String(text[swiftRange])
                        }
                    }
                    
                    if let amountString = amountString {
                        // تنظيف الرقم وتحويله
                        let cleanString = amountString
                            .replacingOccurrences(of: "٫", with: ".") // النقاط العربية
                            .replacingOccurrences(of: "٬", with: "") // الفواصل العربية
                            .replacingOccurrences(of: ",", with: "") // الفواصل الإنجليزية
                            .replacingOccurrences(of: " ", with: "")
                        
                        // تحويل الأرقام العربية إلى إنجليزية إذا لزم الأمر
                        let englishNumbers = convertArabicNumbersToEnglish(cleanString)
                        
                        if let amount = Double(englishNumbers) {
                            return amount
                        }
                    }
                }
            }
            
            return nil
        }
        
        private func convertArabicNumbersToEnglish(_ text: String) -> String {
            let arabicNumbers: [Character: Character] = [
                "٠": "0", "١": "1", "٢": "2", "٣": "3",
                "٤": "4", "٥": "5", "٦": "6", "٧": "7",
                "٨": "8", "٩": "9"
            ]
            
            return String(text.map { arabicNumbers[$0] ?? $0 })
        }
    }
}

// شاشة عرض نتيجة المسح
struct ScannedResultView: View {
    @Binding var scannedAmount: Double
    @Binding var scannedImage: UIImage?
    @Binding var scannedText: String
    @Binding var showResult: Bool
    var onConfirm: (Double) -> Void
    @State private var manualAmount: String = ""
    
    var body: some View {
        VStack(spacing: 20) {
            Text("نتيجة المسح")
                .font(.title)
                .foregroundColor(.white)
                .padding()
            
            if let image = scannedImage {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                    .cornerRadius(10)
                    .padding(.horizontal)
            }
            
            ScrollView {
                Text("النص المستخرج:")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                Text(scannedText)
                    .foregroundColor(.white.opacity(0.8))
                    .multilineTextAlignment(.leading)
                    .padding()
                    .background(Color.white.opacity(0.1))
                    .cornerRadius(10)
            }
            .frame(maxHeight: 150)
            .padding(.horizontal)
            
            if scannedAmount > 0 {
                Text("المبلغ المستخرج: \(Int(scannedAmount)) جنيه")
                    .font(.title2)
                    .foregroundColor(.orange)
                    .padding()
            } else {
                VStack {
                    Text("لم يتم التعرف على المبلغ تلقائياً")
                        .foregroundColor(.red)
                    
                    TextField("أدخل المبلغ يدوياً", text: $manualAmount)
                        .keyboardType(.decimalPad)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                        .padding(.horizontal)
                }
            }
            
            HStack(spacing: 20) {
                Button("إلغاء") {
                    showResult = false
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.gray)
                .foregroundColor(.white)
                .cornerRadius(10)
                
                Button("تأكيد الخصم") {
                    let amountToDeduct: Double
                    if scannedAmount > 0 {
                        amountToDeduct = scannedAmount
                    } else if let manualAmountValue = Double(manualAmount) {
                        amountToDeduct = manualAmountValue
                    } else {
                        return
                    }
                    
                    onConfirm(amountToDeduct)
                    showResult = false
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.orange)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            .padding(.horizontal)
            
            Spacer()
        }
        .padding()
        .background(
            LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
        )
        .presentationDetents([.medium, .large])
    }
}

struct SalaryView_Previews: PreviewProvider {
    static var previews: some View {
        SalaryView()
    }
}


