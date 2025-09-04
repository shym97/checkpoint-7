import UIKit

class Animal {
    let legs: Int
    init (legs : Int) {self.legs = max(legs, 0) }
}

class Dog: Animal {
    init() { super.init( legs: 4 ) }
    public func speak() { print("ARF") }
}

class Cat: Animal {
    let isTame: Bool
    init ( isTame isTameFromInit: Bool) {
        isTame = isTameFromInit
        super.init(legs: 4)
    }
    public func speak() { print("mmow..") }
}

class Corgi: Dog { override func speak() { print ("YAPPA YAPPA YAPPA YAPPA!!!") }}
class Poodle: Dog { override func speak() { print ("BORF BORF!!") }}

class Persian: Cat {
    init() { super.init(isTame: true)}
    override func speak() { print("rrrrroooooowwwwrrrr..") }}
class Lion: Cat {
    init() { super.init(isTame: false)}
    override func speak() { print("ROARW..")}}

let peaches = Corgi()
let curly   = Poodle()
let cheese = Persian()
let simba = Lion()

// testing code

print ("peaches is a dog with \(peaches.legs) legs. peaches says ")
peaches.speak() ; print("\n")
print ("curly is a dog with \(curly.legs) legs. curly says ")
curly.speak() ; print("\n")
print ("cheese is a " + (cheese.isTame ? "tame " : "wild ") + "cat with \(cheese.legs) legs. cheese says ")
cheese.speak() ; print ("\n")
print ("simba is a " + (simba.isTame ? "tame " : "wild ") + "cat with \(simba.legs) legs. simba says")
simba.speak() ; print("\n")
