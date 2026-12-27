import RSS
import Testing

@Suite struct `RSS.Hour Tests` {

    @Test
    func `the hours of a day are 0 to 23, whatever type counts them`() {
        #expect((-1...24).map { RSS.Hour($0)?.value } == [nil] + (0...23).map(Optional.some) + [nil])
        #expect(RSS.Hour(UInt8(23))?.value == 23)
        #expect(RSS.Hour(Int128.max) == nil)
        #expect(RSS.Hour(Int128.min) == nil)
    }
}
