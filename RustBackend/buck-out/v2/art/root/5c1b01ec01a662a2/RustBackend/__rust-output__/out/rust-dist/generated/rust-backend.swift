public func hello_from_rust() -> RustString {
    RustString(ptr: __swift_bridge__$hello_from_rust())
}
public func performCalc(_ op: CalcOperation, _ a: UInt32, _ b: UInt32) -> UInt64 {
    __swift_bridge__$perform_calc(op.intoFfiRepr(), a, b)
}
public func get_versions() -> (RustString, RustString) {
    { let val = __swift_bridge__$get_versions(); return (RustString(ptr: val._0), RustString(ptr: val._1)); }()
}
public func compute_fibonacci(_ n: UInt32) -> FibonacciResult {
    __swift_bridge__$compute_fibonacci(n).intoSwiftRepr()
}
public func async_greet<GenericIntoRustString: IntoRustString>(_ name: GenericIntoRustString) async -> RustString {
    func onComplete(cbWrapperPtr: UnsafeMutableRawPointer?, rustFnRetVal: UnsafeMutableRawPointer?) {
        let wrapper = Unmanaged<CbWrapper$async_greet>.fromOpaque(cbWrapperPtr!).takeRetainedValue()
        wrapper.cb(.success(RustString(ptr: rustFnRetVal!)))
    }

    return await withCheckedContinuation({ (continuation: CheckedContinuation<RustString, Never>) in
        let callback = { rustFnRetVal in
            continuation.resume(with: rustFnRetVal)
        }

        let wrapper = CbWrapper$async_greet(cb: callback)
        let wrapperPtr = Unmanaged.passRetained(wrapper).toOpaque()

        __swift_bridge__$async_greet(wrapperPtr, onComplete, { let rustString = name.intoRustString(); rustString.isOwned = false; return rustString.ptr }())
    })
}
class CbWrapper$async_greet {
    var cb: (Result<RustString, Never>) -> ()

    public init(cb: @escaping (Result<RustString, Never>) -> ()) {
        self.cb = cb
    }
}
public struct FibonacciResult {
    public var input: UInt32
    public var result: UInt64
    public var count: UInt

    public init(input: UInt32,result: UInt64,count: UInt) {
        self.input = input
        self.result = result
        self.count = count
    }

    @inline(__always)
    func intoFfiRepr() -> __swift_bridge__$FibonacciResult {
        { let val = self; return __swift_bridge__$FibonacciResult(input: val.input, result: val.result, count: val.count); }()
    }
}
extension __swift_bridge__$FibonacciResult {
    @inline(__always)
    func intoSwiftRepr() -> FibonacciResult {
        { let val = self; return FibonacciResult(input: val.input, result: val.result, count: val.count); }()
    }
}
extension __swift_bridge__$Option$FibonacciResult {
    @inline(__always)
    func intoSwiftRepr() -> Optional<FibonacciResult> {
        if self.is_some {
            return self.val.intoSwiftRepr()
        } else {
            return nil
        }
    }

    @inline(__always)
    static func fromSwiftRepr(_ val: Optional<FibonacciResult>) -> __swift_bridge__$Option$FibonacciResult {
        if let v = val {
            return __swift_bridge__$Option$FibonacciResult(is_some: true, val: v.intoFfiRepr())
        } else {
            return __swift_bridge__$Option$FibonacciResult(is_some: false, val: __swift_bridge__$FibonacciResult())
        }
    }
}
public enum CalcOperation {
    case Add
    case Multiply
    case Fibonacci
}
extension CalcOperation {
    func intoFfiRepr() -> __swift_bridge__$CalcOperation {
        switch self {
            case CalcOperation.Add:
                return __swift_bridge__$CalcOperation(tag: __swift_bridge__$CalcOperation$Add)
            case CalcOperation.Multiply:
                return __swift_bridge__$CalcOperation(tag: __swift_bridge__$CalcOperation$Multiply)
            case CalcOperation.Fibonacci:
                return __swift_bridge__$CalcOperation(tag: __swift_bridge__$CalcOperation$Fibonacci)
        }
    }
}
extension __swift_bridge__$CalcOperation {
    func intoSwiftRepr() -> CalcOperation {
        switch self.tag {
            case __swift_bridge__$CalcOperation$Add:
                return CalcOperation.Add
            case __swift_bridge__$CalcOperation$Multiply:
                return CalcOperation.Multiply
            case __swift_bridge__$CalcOperation$Fibonacci:
                return CalcOperation.Fibonacci
            default:
                fatalError("Unreachable")
        }
    }
}
extension __swift_bridge__$Option$CalcOperation {
    @inline(__always)
    func intoSwiftRepr() -> Optional<CalcOperation> {
        if self.is_some {
            return self.val.intoSwiftRepr()
        } else {
            return nil
        }
    }
    @inline(__always)
    static func fromSwiftRepr(_ val: Optional<CalcOperation>) -> __swift_bridge__$Option$CalcOperation {
        if let v = val {
            return __swift_bridge__$Option$CalcOperation(is_some: true, val: v.intoFfiRepr())
        } else {
            return __swift_bridge__$Option$CalcOperation(is_some: false, val: __swift_bridge__$CalcOperation())
        }
    }
}
extension CalcOperation: Vectorizable {
    public static func vecOfSelfNew() -> UnsafeMutableRawPointer {
        __swift_bridge__$Vec_CalcOperation$new()
    }

    public static func vecOfSelfFree(vecPtr: UnsafeMutableRawPointer) {
        __swift_bridge__$Vec_CalcOperation$drop(vecPtr)
    }

    public static func vecOfSelfPush(vecPtr: UnsafeMutableRawPointer, value: Self) {
        __swift_bridge__$Vec_CalcOperation$push(vecPtr, value.intoFfiRepr())
    }

    public static func vecOfSelfPop(vecPtr: UnsafeMutableRawPointer) -> Optional<Self> {
        let maybeEnum = __swift_bridge__$Vec_CalcOperation$pop(vecPtr)
        return maybeEnum.intoSwiftRepr()
    }

    public static func vecOfSelfGet(vecPtr: UnsafeMutableRawPointer, index: UInt) -> Optional<Self> {
        let maybeEnum = __swift_bridge__$Vec_CalcOperation$get(vecPtr, index)
        return maybeEnum.intoSwiftRepr()
    }

    public static func vecOfSelfGetMut(vecPtr: UnsafeMutableRawPointer, index: UInt) -> Optional<Self> {
        let maybeEnum = __swift_bridge__$Vec_CalcOperation$get_mut(vecPtr, index)
        return maybeEnum.intoSwiftRepr()
    }

    public static func vecOfSelfAsPtr(vecPtr: UnsafeMutableRawPointer) -> UnsafePointer<Self> {
        UnsafePointer<Self>(OpaquePointer(__swift_bridge__$Vec_CalcOperation$as_ptr(vecPtr)))
    }

    public static func vecOfSelfLen(vecPtr: UnsafeMutableRawPointer) -> UInt {
        __swift_bridge__$Vec_CalcOperation$len(vecPtr)
    }
}


