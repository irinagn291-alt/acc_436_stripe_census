import SwiftUI

private let fieldInk = Color(red: 0.07, green: 0.17, blue: 0.14)
private let paper = Color(red: 0.96, green: 0.94, blue: 0.88)

private let ochre = Color(red:0.90,green:0.64,blue:0.27)
private let vermilion = Color(red:0.55,green:0.19,blue:0.12)
private struct ArchivePaper: View {
    var body:some View {
        Canvas { ctx,s in
            ctx.fill(Path(CGRect(origin:.zero,size:s)),with:.color(paper))
            for y in stride(from:0,to:s.height,by:7) {
                var line=Path();line.move(to:CGPoint(x:0,y:y));line.addLine(to:CGPoint(x:s.width,y:y+0.6))
                ctx.stroke(line,with:.color(fieldInk.opacity(0.045)),lineWidth:0.65)
            }
            var dots=Path()
            for y in stride(from:0,to:Int(s.height),by:13) {for i in 0..<9 {
                let x=CGFloat((i*103+y*13)%max(1,Int(s.width)))
                dots.addEllipse(in:CGRect(x:x,y:CGFloat(y+i%3),width:1.2,height:1.2))
            }}
            ctx.fill(dots,with:.color(fieldInk.opacity(0.12)))
        }.ignoresSafeArea().accessibilityHidden(true)
    }
}
private struct FieldStamp:ButtonStyle {
    var filled=false
    func makeBody(configuration:Configuration)->some View {
        configuration.label.font(.custom("Courier-Bold",size:15,relativeTo:.body)).multilineTextAlignment(.center)
            .padding(.horizontal,11).padding(.vertical,10).foregroundStyle(filled ? paper:fieldInk)
            .background(filled ? fieldInk:paper).border(fieldInk,width:1.4)
            .opacity(configuration.isPressed ? 0.75:1)
    }
}
private struct SpecimenMount: ViewModifier {
    func body(content:Content)->some View {
        content.padding(7).background(Color(red:0.99,green:0.97,blue:0.88))
            .overlay {Rectangle().stroke(fieldInk.opacity(0.65),lineWidth:1)}
            .overlay(alignment:.topLeading){Rectangle().fill(ochre.opacity(0.78)).frame(width:38,height:11).rotationEffect(.degrees(-13)).offset(x:9,y:-3)}
            .shadow(color:fieldInk.opacity(0.14),radius:1,x:2,y:3)
    }
}
private struct IndexRuler:View {
    var body:some View {Canvas { ctx,s in
        var p=Path()
        for i in 0...80 {
            let x=s.width*CGFloat(i)/80;p.move(to:CGPoint(x:x,y:0));p.addLine(to:CGPoint(x:x,y:i%5==0 ? s.height:s.height*0.42))
        }
        ctx.stroke(p,with:.color(fieldInk.opacity(0.72)),lineWidth:1)
    }.frame(height:8).accessibilityHidden(true)}
}

private struct ArchivePress:ButtonStyle {
    func makeBody(configuration:Configuration)->some View {configuration.label.scaleEffect(configuration.isPressed ? 0.985:1)}
}

struct FlankPrint: View {
    let specimen: Int
    var body: some View {
        Canvas { context, size in
            context.scaleBy(x: size.width / 300, y: size.height / 110)
            context.fill(Path(CGRect(x: 0, y: 0, width: 300, height: 110)),
                         with: .linearGradient(Gradient(colors: [Color(red: 0.87, green: 0.52, blue: 0.22), Color(red: 0.99, green: 0.84, blue: 0.59)]),
                                               startPoint: .zero, endPoint: CGPoint(x: 20, y: 110)))
            for i in 0..<6 {
                let mark = (specimen >> (2 * i)) & 3
                let x = CGFloat(i * 49 + 13)
                let lean: CGFloat = mark & 1 == 0 ? 15 : -9
                var stripe = Path()
                stripe.move(to: CGPoint(x: x - 9, y: 0))
                stripe.addQuadCurve(to: CGPoint(x: x + lean, y: 84), control: CGPoint(x: x - 2, y: 54))
                stripe.addQuadCurve(to: CGPoint(x: x + 14, y: 0), control: CGPoint(x: x + lean + 12, y: 52))
                stripe.closeSubpath()
                if mark & 2 != 0 {
                    stripe.move(to: CGPoint(x: x + 4, y: 41))
                    stripe.addQuadCurve(to: CGPoint(x: x + 26, y: 14), control: CGPoint(x: x + 19, y: 38))
                    stripe.addQuadCurve(to: CGPoint(x: x + lean + 3, y: 64), control: CGPoint(x: x + 25, y: 43))
                    stripe.closeSubpath()
                }
                context.fill(stripe, with: .color(fieldInk))
                var lower = Path()
                lower.move(to: CGPoint(x: x + 17, y: 110))
                lower.addQuadCurve(to: CGPoint(x: x + 33, y: 81), control: CGPoint(x: x + 26, y: 86))
                lower.addLine(to: CGPoint(x: x + 28, y: 110))
                context.fill(lower, with: .color(fieldInk))
            }
        }
        .clipped()
    }
}

@main struct StripeCensusApp: App {
    var body: some Scene { WindowGroup { FieldStation() } }
}

struct FieldStation: View {
    @AppStorage("fieldJournal") private var saved = Data()
    @AppStorage("filedSurveys") private var oldMask = 0
    @AppStorage("currentSurvey") private var oldLevel = 0
    @State private var path = [Int]()
#if DEBUG
    init() {
        let routes = [-1, 1, -1, -2, -3]
        if let slide = storeSlide, (1...routes.count).contains(slide) {
            _path = State(initialValue: [routes[slide-1]])
        }
    }
#endif
    @Environment(\.dynamicTypeSize) private var typeSize
    private var journal: FieldJournal {
#if DEBUG
        if let slide = storeSlide {
            var sample = FieldJournal()
            sample.filed = Set(0..<24).union([37,39,54,72])
            sample.perfect = Set(0..<17)
            sample.campaign = FieldRun(level: slide == 3 ? 76 : 25)
            sample.challenge = FieldRun(level: 61, submitted: true)
            sample.day = "2026-11-30"
            sample.days = [sample.day,"2026-11-28","2026-11-27"]
            return sample
        }
#endif
        return FieldJournal.load(saved,oldMask:oldMask,oldLevel:oldLevel)
    }
    private func edit(_ action:(inout FieldJournal)->Void) {
        var next = journal
        action(&next)
        if let encoded = try? JSONEncoder().encode(next) { saved = encoded }
    }
    private func startDaily() {
        let day = Date.now.formatted(.iso8601.year().month().day())
        if journal.day != day {
            edit { j in
                j.day = day
                j.challenge = FieldRun(level:day.utf8.reduce(0) { ($0*31 + Int($1)) % Survey.count })
            }
        }
        path.append(-2)
    }
    var body:some View {
        NavigationStack(path:$path) {
            GeometryReader { page in
                let spread = page.size.width >= 740 && !typeSize.isAccessibilitySize
                let layout = spread ? AnyLayout(HStackLayout(alignment:.center,spacing:28)) : AnyLayout(VStackLayout(alignment:.leading,spacing:13))
                ScrollView { layout {
                    Button {path.append(-1)} label:{
                        VStack(spacing:11) {
                            HStack {
                                Image(systemName:"leaf.fill");Rectangle().frame(height:0.8)
                                Text(verbatim:"\(journal.filed.count) / \(Survey.count)").font(.custom("Courier-Bold",size:13))
                            }.foregroundStyle(ochre)
                            Text("Stripe Census").font(.custom("Baskerville-Bold",size:52,relativeTo:.largeTitle))
                                .tracking(-1.8).multilineTextAlignment(.center).foregroundStyle(paper)
                            GeometryReader { geo in
                                Image("FieldCover").resizable().scaledToFill().frame(width:geo.size.width,height:geo.size.height).clipped()
                            }.frame(height:spread ? 300:141).padding(3).border(ochre,width:1)
                            HStack {Text("Open survey \(journal.campaign.level+1)").font(.custom("Courier-Bold",size:17,relativeTo:.headline))
                                Spacer();Image(systemName:"arrow.forward")
                            }.foregroundStyle(fieldInk).padding(9).background(ochre)
                        }.padding(.vertical,15).padding(.horizontal,14)
                        .overlay{Rectangle().stroke(ochre.opacity(0.8),lineWidth:1)}
                        .padding(7).padding(.leading,12).background(fieldInk)
                        .overlay(alignment:.leading){
                            HStack(spacing:3){Rectangle().fill(.black.opacity(0.36)).frame(width:7)
                                Rectangle().fill(ochre.opacity(0.55)).frame(width:1);Rectangle().fill(ochre.opacity(0.35)).frame(width:1)}
                        }.shadow(color:fieldInk.opacity(0.34),radius:2,x:3,y:4)
                    }.buttonStyle(ArchivePress()).accessibilityIdentifier("continue").frame(maxWidth:.infinity)
                    VStack(alignment:.leading,spacing:13) {
                    HStack {
                        Button {startDaily()} label:{Label("Daily sighting",systemImage:"sun.max")}.accessibilityIdentifier("daily")
                        Spacer()
                        Button {path.append(-3)} label:{Label("Merit badges",systemImage:"seal")}.accessibilityIdentifier("awards")
                    }.buttonStyle(FieldStamp()).padding(.vertical,6)
                    IndexRuler()
                    Text("Expeditions").font(.custom("Baskerville-Italic",size:30,relativeTo:.title))
                    LazyVGrid(columns:[GridItem(.adaptive(minimum:typeSize.isAccessibilitySize ? 280:145),spacing:13)],spacing:12){
                        ForEach(Survey.titles.indices,id:\.self){ i in
                            Button {path.append(i)} label:{
                                VStack(alignment:.leading,spacing:5){
                                    HStack {Text(String(format:"%02d",i+1));Spacer();Text("\(journal.filed.filter{$0/18==i}.count)/18")}.font(.custom("Courier-Bold",size:13)).foregroundStyle(vermilion)
                                    Text(LocalizedStringKey(Survey.titles[i])).font(.custom("Baskerville-Bold",size:22,relativeTo:.title3)).multilineTextAlignment(.leading)
                                }.frame(maxWidth:.infinity,minHeight:56,alignment:.leading).padding(.vertical,6)
                                .overlay(alignment:.top){Rectangle().fill(fieldInk).frame(height:1)}
                            }.buttonStyle(ArchivePress()).accessibilityIdentifier("chapter-\(i)")
                        }
                    }
                    }.frame(maxWidth:.infinity)
                }.padding(.horizontal,22).padding(.vertical,15).frame(maxWidth:spread ? 1180:760)
                 .frame(maxWidth:.infinity,minHeight:spread ? page.size.height:nil)
                }
            }.frame(maxWidth:.infinity).background{ArchivePaper()}.toolbar(.hidden,for:.navigationBar)
            .navigationDestination(for:Int.self){dest in
                if dest == -3 {badges} else if dest<0 {desk(daily:dest == -2)} else {chapter(dest)}
            }
        }.tint(fieldInk).foregroundStyle(fieldInk).preferredColorScheme(.light)
    }
    private func chapter(_ n:Int)->some View {
        ScrollView {VStack(alignment:.leading,spacing:14){
            Text(LocalizedStringKey(Survey.titles[n])).font(.custom("Baskerville-Bold",size:38,relativeTo:.largeTitle))
            IndexRuler()
            LazyVGrid(columns:[GridItem(.adaptive(minimum:135),spacing:14)],spacing:16){
                ForEach(n*18..<n*18+18,id:\.self){ i in
                    Button {if journal.campaign.level != i {edit{$0.campaign=FieldRun(level:i)}};path.append(-1)} label:{
                        VStack(alignment:.leading,spacing:6){
                            FlankPrint(specimen:Survey(number:i).target).frame(height:48)
                            HStack{Text("Survey \(i+1)").font(.custom("Courier-Bold",size:15));Spacer()
                                Image(systemName:journal.perfect.contains(i) ? "seal.fill":journal.filed.contains(i) ? "checkmark.circle":"circle") }
                        }.modifier(SpecimenMount())
                    }.buttonStyle(ArchivePress())
                }
            }
        }.padding(20).frame(maxWidth:780)}.frame(maxWidth:.infinity).background{ArchivePaper()}
        .navigationTitle("Expeditions").navigationBarTitleDisplayMode(.inline)
    }
    private var badges:some View {
        ScrollView { VStack(alignment:.leading,spacing:16){
            Text("Merit badges").font(.custom("Baskerville-Bold",size:41,relativeTo:.largeTitle))
            IndexRuler()
            badge("First identification",journal.filed.count,1)
            badge("Make 18 first-attempt matches",journal.perfect.count,18)
            badge("File a print in all six expeditions",Set(journal.filed.map{$0/18}).count,6)
            badge("Identify seven daily sightings",journal.days.count,7)
            badge("File all 108 surveys",journal.filed.count,Survey.count)
        }.padding(22).frame(maxWidth:650)}.frame(maxWidth:.infinity).background{ArchivePaper()}
        .navigationTitle("Stripe Census").navigationBarTitleDisplayMode(.inline)
    }
    private func badge(_ title:LocalizedStringKey,_ n:Int,_ goal:Int)->some View {
        HStack(spacing:14){Image(systemName:n>=goal ? "seal.fill":"seal").font(.largeTitle)
            VStack(alignment:.leading){Text(title).font(.custom("Baskerville-Bold",size:22,relativeTo:.headline))
                Text(verbatim:"\(min(n,goal)) / \(goal)").font(.custom("Courier-Bold",size:14))};Spacer()
        }.foregroundStyle(n>=goal ? vermilion:fieldInk).padding(.vertical,9).overlay(alignment:.bottom){Rectangle().frame(height:1)}
    }
    private func desk(daily:Bool) -> some View {
        let run = daily ? journal.challenge : journal.campaign
        let survey = Survey(number:run.level)
        return ScrollView {
            VStack(alignment:.leading,spacing:14) {
                Text(LocalizedStringKey(Survey.titles[survey.chapter])).font(.custom("Baskerville-Bold",size:37,relativeTo:.title))
                IndexRuler()
                if daily { Text("Identify on your first attempt for the daily badge.").font(.subheadline.bold()) }
                if survey.mirror { Label("The field print is mirrored.",systemImage:"arrow.left.and.right") }
                if survey.fragment { Text("Compare stripes \(survey.visible.lowerBound+1)–\(survey.visible.upperBound) from the left of each archive print.") }
                if survey.memory { Text("Study the print, then cover it to reveal the samples.") }
                if !survey.fragment && !survey.mirror && !survey.memory { Text("Match the tiger’s flank to its archive print. Look at the lean and fork of each stripe.") }
                if !survey.memory || run.studying || run.submitted {
                    GeometryReader { geo in
                        let step = geo.size.width / CGFloat(survey.visible.count)
                        FlankPrint(specimen:survey.target)
                            .frame(width:step*6,height:geo.size.height)
                            .offset(x:-step*CGFloat(survey.sampleStart))
                            .frame(width:geo.size.width,height:geo.size.height,alignment:.leading).clipped()
                            .scaleEffect(x:survey.mirror ? -1:1,y:1)
                            .saturation(survey.night ? 0:1)
                    }.environment(\.layoutDirection,.leftToRight).frame(height:126).modifier(SpecimenMount()).padding(.vertical,4).accessibilityLabel("Field print")
                }
                if survey.memory && run.studying && !run.submitted {
                    Button("Cover field print") { edit { if daily { $0.challenge.studying=false } else { $0.campaign.studying=false } } }.buttonStyle(FieldStamp(filled:true))
                } else {
                    ForEach(Array(survey.plates.enumerated()),id:\.offset) { index,specimen in
                        Button { edit { $0.answer(index,daily:daily) } } label: {
                            HStack {
                                Text(verbatim:["A","B","C","D"][index]).font(.custom("Baskerville-BoldItalic",size:27)).frame(width:28).foregroundStyle(vermilion)
                                FlankPrint(specimen:specimen).frame(height:52)
                                Image(systemName:run.submitted && specimen == survey.target ? "checkmark.circle.fill" : run.missed.contains(index) ? "xmark.circle" : "circle")
                            }.padding(.vertical,7).foregroundStyle(fieldInk).overlay(alignment:.bottom){Rectangle().fill(fieldInk.opacity(0.55)).frame(height:1)}
                        }.buttonStyle(ArchivePress()).disabled(run.submitted || run.missed.contains(index))
                            .accessibilityLabel(Text("Archive print \(index+1)")).accessibilityIdentifier("print-\(index)")
                    }
                }
                if run.submitted {
                    Label(run.missed.isEmpty ? "First-attempt match" : "Match recorded",systemImage:"checkmark.seal.fill").font(.headline)
                    if daily { Text(journal.days.contains(journal.day) ? "Daily badge earned" : "Sighting filed. A new badge challenge opens tomorrow.") }
                    HStack {
                        if !daily && run.level+1 < Survey.count {
                            Button("Next survey") { edit { $0.campaign=FieldRun(level:run.level+1) } }.buttonStyle(FieldStamp(filled:true))
                        }
                        Button("Replay") { edit { if daily { $0.challenge=FieldRun(level:run.level) } else { $0.campaign=FieldRun(level:run.level) } } }
                            .buttonStyle(FieldStamp())
                    }
                } else if !run.missed.isEmpty { Text("Look again at the stripe tips.").font(.callout) }
            }.padding(20).frame(maxWidth:590)
        }.frame(maxWidth:.infinity).background{ArchivePaper()}
        .navigationTitle(daily ? Text("Daily sighting"):Text("Survey \(run.level+1)")).navigationBarTitleDisplayMode(.inline)
    }
}

#if DEBUG
private var storeSlide: Int? {
    let info = ProcessInfo.processInfo
    guard info.arguments.contains("-AppStoreScreenshots") || info.environment["APPSTORE_SCREENSHOTS"] == "1" else { return nil }
    if let index = info.arguments.firstIndex(of: "-AppStoreScreenshotScreen"), index+1 < info.arguments.count {
        return Int(info.arguments[index+1])
    }
    return Int(info.environment["APPSTORE_SCREENSHOT_SCREEN"] ?? "0")
}
#endif
