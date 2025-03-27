package tokensplit

import std.collection.*
import std.unicode.*

// NumAndLetterWordFilter that implements the WordFilter interface
class NumAndLetterWordFilter <: WordFilter {
    // filter() that implements the WordFilter interface
    public func filter(text: String): Bool {
        let textRune = text.runes()
        for (i in textRune) {
            if (isHan(i)) {
                return false
            } else if (isSpace(i)) {
                return false
            } else if (isControl(i)) {
                return false
            } else if (isPunct(i)) {
                return false
            }
        }
        return true
    }
}

func isHan(r: Rune): Bool {
    if (r.toString().size == 3) {
        return true
    }
    return false
}

var properties = HashMap<UInt32, String>(
    [
        (0x00, "pC"), // '\x00'
        (0x01, "pC"), // '\x01'
        (0x02, "pC"), // '\x02'
        (0x03, "pC"), // '\x03'
        (0x04, "pC"), // '\x04'
        (0x05, "pC"), // '\x05'
        (0x06, "pC"), // '\x06'
        (0x07, "pC"), // '\a'
        (0x08, "pC"), // '\b'
        (0x09, "pC"), // '\t'
        (0x0A, "pC"), // '\n'
        (0x0B, "pC"), // '\v'
        (0x0C, "pC"), // '\f'
        (0x0D, "pC"), // '\r'
        (0x0E, "pC"), // '\x0e'
        (0x0F, "pC"), // '\x0f'
        (0x10, "pC"), // '\x10'
        (0x11, "pC"), // '\x11'
        (0x12, "pC"), // '\x12'
        (0x13, "pC"), // '\x13'
        (0x14, "pC"), // '\x14'
        (0x15, "pC"), // '\x15'
        (0x16, "pC"), // '\x16'
        (0x17, "pC"), // '\x17'
        (0x18, "pC"), // '\x18'
        (0x19, "pC"), // '\x19'
        (0x1A, "pC"), // '\x1a'
        (0x1B, "pC"), // '\x1b'
        (0x1C, "pC"), // '\x1c'
        (0x1D, "pC"), // '\x1d'
        (0x1E, "pC"), // '\x1e'
        (0x1F, "pC"), // '\x1f'
        (0x20, "pZ"), // ' '
        (0x21, "pP"), // '!'
        (0x22, "pP"), // '"'
        (0x23, "pP"), // '#'
        (0x24, "pS"), // '$'
        (0x25, "pP"), // '%'
        (0x26, "pP"), // '&'
        (0x27, "pP"), // '\''
        (0x28, "pP"), // '('
        (0x29, "pP"), // ')'
        (0x2A, "pP"), // '*'
        (0x2B, "pS"), // '+'
        (0x2C, "pP"), // '),'
        (0x2D, "pP"), // '-'
        (0x2E, "pP"), // '.'
        (0x2F, "pP"), // '/'
        (0x30, "pN"), // '0'
        (0x31, "pN"), // '1'
        (0x32, "pN"), // '2'
        (0x33, "pN"), // '3'
        (0x34, "pN"), // '4'
        (0x35, "pN"), // '5'
        (0x36, "pN"), // '6'
        (0x37, "pN"), // '7'
        (0x38, "pN"), // '8'
        (0x39, "pN"), // '9'
        (0x3A, "pP"), // ','
        (0x3B, "pP"), // ';'
        (0x3C, "pS"), // '<'
        (0x3D, "pS"), // ','
        (0x3E, "pS"), // '>'
        (0x3F, "pP"), // '?'
        (0x40, "pP"), // '@'
        (0x41, "pLu"), // 'A'
        (0x42, "pLu"), // 'B'
        (0x43, "pLu"), // 'C'
        (0x44, "pLu"), // 'D'
        (0x45, "pLu"), // 'E'
        (0x46, "pLu"), // 'F'
        (0x47, "pLu"), // 'G'
        (0x48, "pLu"), // 'H'
        (0x49, "pLu"), // 'I'
        (0x4A, "pLu"), // 'J'
        (0x4B, "pLu"), // 'K'
        (0x4C, "pLu"), // 'L'
        (0x4D, "pLu"), // 'M'
        (0x4E, "pLu"), // 'N'
        (0x4F, "pLu"), // 'O'
        (0x50, "pLu"), // 'P'
        (0x51, "pLu"), // 'Q'
        (0x52, "pLu"), // 'R'
        (0x53, "pLu"), // 'S'
        (0x54, "pLu"), // 'T'
        (0x55, "pLu"), // 'U'
        (0x56, "pLu"), // 'V'
        (0x57, "pLu"), // 'W'
        (0x58, "pLu"), // 'X'
        (0x59, "pLu"), // 'Y'
        (0x5A, "pLu"), // 'Z'
        (0x5B, "pP"), // '['
        (0x5C, "pP"), // '\\'
        (0x5D, "pP"), // ']'
        (0x5E, "pS"), // '^'
        (0x5F, "pP"), // '_'
        (0x60, "pS"), // '`'
        (0x61, "pLl"), // 'a'
        (0x62, "pLl"), // 'b'
        (0x63, "pLl"), // 'c'
        (0x64, "pLl"), // 'd'
        (0x65, "pLl"), // 'e'
        (0x66, "pLl"), // 'f'
        (0x67, "pLl"), // 'g'
        (0x68, "pLl"), // 'h'
        (0x69, "pLl"), // 'i'
        (0x6A, "pLl"), // 'j'
        (0x6B, "pLl"), // 'k'
        (0x6C, "pLl"), // 'l'
        (0x6D, "pLl"), // 'm'
        (0x6E, "pLl"), // 'n'
        (0x6F, "pLl"), // 'o'
        (0x70, "pLl"), // 'p'
        (0x71, "pLl"), // 'q'
        (0x72, "pLl"), // 'r'
        (0x73, "pLl"), // 's'
        (0x74, "pLl"), // 't'
        (0x75, "pLl"), // 'u'
        (0x76, "pLl"), // 'v'
        (0x77, "pLl"), // 'w'
        (0x78, "pLl"), // 'x'
        (0x79, "pLl"), // 'y'
        (0x7A, "pLl"), // 'z'
        (0x7B, "pP"), // '{'
        (0x7C, "pS"), // '|'
        (0x7D, "pP"), // '}'
        (0x7E, "pS"), // '~'
        (0x7F, "pC"), // '\x7f'
        (0x80, "pC"), // '\u0080'
        (0x81, "pC"), // '\u0081'
        (0x82, "pC"), // '\u0082'
        (0x83, "pC"), // '\u0083'
        (0x84, "pC"), // '\u0084'
        (0x85, "pC"), // '\u0085'
        (0x86, "pC"), // '\u0086'
        (0x87, "pC"), // '\u0087'
        (0x88, "pC"), // '\u0088'
        (0x89, "pC"), // '\u0089'
        (0x8A, "pC"), // '\u008a'
        (0x8B, "pC"), // '\u008b'
        (0x8C, "pC"), // '\u008c'
        (0x8D, "pC"), // '\u008d'
        (0x8E, "pC"), // '\u008e'
        (0x8F, "pC"), // '\u008f'
        (0x90, "pC"), // '\u0090'
        (0x91, "pC"), // '\u0091'
        (0x92, "pC"), // '\u0092'
        (0x93, "pC"), // '\u0093'
        (0x94, "pC"), // '\u0094'
        (0x95, "pC"), // '\u0095'
        (0x96, "pC"), // '\u0096'
        (0x97, "pC"), // '\u0097'
        (0x98, "pC"), // '\u0098'
        (0x99, "pC"), // '\u0099'
        (0x9A, "pC"), // '\u009a'
        (0x9B, "pC"), // '\u009b'
        (0x9C, "pC"), // '\u009c'
        (0x9D, "pC"), // '\u009d'
        (0x9E, "pC"), // '\u009e'
        (0x9F, "pC"), // '\u009f'
        (0xA0, "pZ"), // '\u00a0'
        (0xA1, "pP"), // '¡'
        (0xA2, "pS"), // '¢'
        (0xA3, "pS"), // '£'
        (0xA4, "pS"), // '¤'
        (0xA5, "pS"), // '¥'
        (0xA6, "pS"), // '¦'
        (0xA7, "pP"), // '§'
        (0xA8, "pS"), // '¨'
        (0xA9, "pS"), // '©'
        (0xAA, "pLo"), // 'ª'
        (0xAB, "pP"), // '«'
        (0xAC, "pS"), // '¬'
        (0xAD, "0"), // '\u00ad'
        (0xAE, "pS"), // '®'
        (0xAF, "pS"), // '¯'
        (0xB0, "pS"), // '°'
        (0xB1, "pS"), // '±'
        (0xB2, "pN"), // '²'
        (0xB3, "pN"), // '³'
        (0xB4, "pS"), // '´'
        (0xB5, "pLl"), // 'µ'
        (0xB6, "pP"), // '¶'
        (0xB7, "pP"), // '·'
        (0xB8, "pS"), // '¸'
        (0xB9, "pN"), // '¹'
        (0xBA, "pLo"), // 'º'
        (0xBB, "pP"), // '»'
        (0xBC, "pN"), // '¼'
        (0xBD, "pN"), // '½'
        (0xBE, "pN"), // '¾'
        (0xBF, "pP"), // '¿'
        (0xC0, "pLu"), // 'À'
        (0xC1, "pLu"), // 'Á'
        (0xC2, "pLu"), // 'Â'
        (0xC3, "pLu"), // 'Ã'
        (0xC4, "pLu"), // 'Ä'
        (0xC5, "pLu"), // 'Å'
        (0xC6, "pLu"), // 'Æ'
        (0xC7, "pLu"), // 'Ç'
        (0xC8, "pLu"), // 'È'
        (0xC9, "pLu"), // 'É'
        (0xCA, "pLu"), // 'Ê'
        (0xCB, "pLu"), // 'Ë'
        (0xCC, "pLu"), // 'Ì'
        (0xCD, "pLu"), // 'Í'
        (0xCE, "pLu"), // 'Î'
        (0xCF, "pLu"), // 'Ï'
        (0xD0, "pLu"), // 'Ð'
        (0xD1, "pLu"), // 'Ñ'
        (0xD2, "pLu"), // 'Ò'
        (0xD3, "pLu"), // 'Ó'
        (0xD4, "pLu"), // 'Ô'
        (0xD5, "pLu"), // 'Õ'
        (0xD6, "pLu"), // 'Ö'
        (0xD7, "pS"), // '×'
        (0xD8, "pLu"), // 'Ø'
        (0xD9, "pLu"), // 'Ù'
        (0xDA, "pLu"), // 'Ú'
        (0xDB, "pLu"), // 'Û'
        (0xDC, "pLu"), // 'Ü'
        (0xDD, "pLu"), // 'Ý'
        (0xDE, "pLu"), // 'Þ'
        (0xDF, "pLl"), // 'ß'
        (0xE0, "pLl"), // 'à'
        (0xE1, "pLl"), // 'á'
        (0xE2, "pLl"), // 'â'
        (0xE3, "pLl"), // 'ã'
        (0xE4, "pLl"), // 'ä'
        (0xE5, "pLl"), // 'å'
        (0xE6, "pLl"), // 'æ'
        (0xE7, "pLl"), // 'ç'
        (0xE8, "pLl"), // 'è'
        (0xE9, "pLl"), // 'é'
        (0xEA, "pLl"), // 'ê'
        (0xEB, "pLl"), // 'ë'
        (0xEC, "pLl"), // 'ì'
        (0xED, "pLl"), // 'í'
        (0xEE, "pLl"), // 'î'
        (0xEF, "pLl"), // 'ï'
        (0xF0, "pLl"), // 'ð'
        (0xF1, "pLl"), // 'ñ'
        (0xF2, "pLl"), // 'ò'
        (0xF3, "pLl"), // 'ó'
        (0xF4, "pLl"), // 'ô'
        (0xF5, "pLl"), // 'õ'
        (0xF6, "pLl"), // 'ö'
        (0xF7, "pS"), // '÷'
        (0xF8, "pLl"), // 'ø'
        (0xF9, "pLl"), // 'ù'
        (0xFA, "pLl"), // 'ú'
        (0xFB, "pLl"), // 'û'
        (0xFC, "pLl"), // 'ü'
        (0xFD, "pLl"), // 'ý'
        (0xFE, "pLl"), // 'þ'
        (0xFF, "pLl") // 'ÿ'
    ]
)

func isSpace(r: Rune): Bool {
    if (UInt32(r) <= 255) {
        if ((UInt32(r) == 0x20) || (UInt32(r) == 0xA0)) {
            return true
        }
    }
    return false
}

func isControl(r: Rune): Bool {
    if (UInt32(r) <= 255) {
        if (properties.get(UInt32(r)) == "pC") {
            return true
        }
    }
    return false
}

func isPunct(r: Rune): Bool {
    if (UInt32(r) <= 255) {
        if (properties.get(UInt32(r)) == "pP") {
            return true
        }
    }
    return false
}
