import Foundation

struct Survey {
    let number: Int
    static let count = 108
    static let titles = ["Field basics","Reflected tracks","Broken reeds","Night exposure","From memory","Expert transect"]
    static let icons = ["leaf","arrow.left.and.right","viewfinder","moon.stars","eye.slash","scope"]
    var chapter: Int { number / 18 }
    var mirror: Bool { chapter == 1 || (chapter == 5 && number.isMultiple(of:2)) }
    var fragment: Bool { chapter == 2 || (chapter == 5 && number.isMultiple(of:3)) }
    var memory: Bool { chapter == 4 || (chapter == 5 && !number.isMultiple(of:2)) }
    var night: Bool { chapter == 3 || chapter == 5 }
    var sampleStart: Int { fragment ? number % 4 : 0 }
    var visible: Range<Int> { sampleStart..<(fragment ? sampleStart+3 : 6) }
    var target: Int { (0xA73 + number * 811) & 0xFFF }
    var plates: [Int] {
        if chapter == 0 {
            let original = [target,target ^ (3 << (2*(number%6))),target ^ (1 << (2*((number+2)%6)))]
            return (0..<3).map { original[($0 + number*7 + 1)%3] }
        }
        let positions = Array(visible)
        // All decoys differ within the visible sample, including cropped surveys.
        let decoys = (0..<3).map { index -> Int in
            let mark = positions[(number + index) % positions.count]
            return target ^ ((1 + (index + number) % 3) << (2*mark))
        }
        var candidates = decoys
        candidates.insert(target,at:(number*13 + number/4) % 4)
        return candidates
    }
}

struct FieldRun: Codable {
    var level: Int
    var missed = Set<Int>()
    var submitted = false
    var studying = true
}

struct FieldJournal: Codable {
    var campaign = FieldRun(level:0)
    var challenge = FieldRun(level:0)
    var filed = Set<Int>()
    var perfect = Set<Int>()
    var days = Set<String>()
    var day = ""
    var missedChallengeDay: String?

    static func load(_ data: Data, oldMask: Int, oldLevel:Int) -> Self {
        if let journal = try? JSONDecoder().decode(Self.self,from:data) { return journal }
        var result = Self()
        result.filed = Set((0..<18).filter { oldMask & (1 << $0) != 0 })
        let level = min(17,max(0,oldLevel))
        result.campaign = FieldRun(level:level,submitted:result.filed.contains(level))
        return result
    }
    mutating func answer(_ index:Int, daily:Bool) {
        var run = daily ? challenge : campaign
        let survey = Survey(number:run.level)
        guard !run.submitted, survey.plates.indices.contains(index), !(survey.memory && run.studying) else { return }
        if survey.plates[index] == survey.target {
            run.submitted = true
            if daily {
                if run.missed.isEmpty && missedChallengeDay != day { days.insert(day) }
            } else {
                filed.insert(run.level)
                if run.missed.isEmpty { perfect.insert(run.level) }
            }
        } else {
            run.missed.insert(index)
            if daily { missedChallengeDay = day }
        }
        if daily { challenge = run } else { campaign = run }
    }
}
