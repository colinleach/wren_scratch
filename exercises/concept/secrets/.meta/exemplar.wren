class Secrets {
  static shiftBack(value, places) { value >> places }

  static setBits(value, mask) { value | mask }

  static flipBits(value, mask) { value ^ mask }

  static clearBits(value, mask) { value & ~mask }

  static decrypt(value) {
    var cleared = clearBits(value, 0xc0)
    var flipped = flipBits(cleared, 0x3c)
    return shiftBack(flipped, 2)
  }
}
