pub use ffi::*;

#[swift_bridge::bridge]
mod ffi {
    #[swift_bridge(swift_repr = "struct")]
    struct FibonacciResult {
        input: u32,
        result: u64,
        count: usize,
    }

    enum CalcOperation {
        Add,
        Multiply,
        Fibonacci,
    }

    extern "Rust" {
        fn hello_from_rust() -> String;

        #[swift_bridge(swift_name = "performCalc")]
        fn perform_calc(op: CalcOperation, a: u32, b: u32) -> u64;

        fn get_versions() -> (String, String);

        fn compute_fibonacci(n: u32) -> FibonacciResult;

        async fn async_greet(name: String) -> String;
    }
}

fn hello_from_rust() -> String {
    format!("Hello from Rust 🦀")
}

fn perform_calc(op: ffi::CalcOperation, a: u32, b: u32) -> u64 {
    match op {
        ffi::CalcOperation::Add => (a + b) as u64,
        ffi::CalcOperation::Multiply => (a * b) as u64,
        ffi::CalcOperation::Fibonacci => fibonacci(a).into(),
    }
}

fn get_versions() -> (String, String) {
    (
        format!("Swift 6.3"),
        format!("Rust {}", env!("CARGO_PKG_VERSION")),
    )
}

fn compute_fibonacci(n: u32) -> ffi::FibonacciResult {
    ffi::FibonacciResult {
        input: n,
        result: fibonacci(n),
        count: n.saturating_add(1) as usize,
    }
}

async fn async_greet(name: String) -> String {
    format!("Hello {}, this is async Rust 🦀", name)
}

fn fibonacci(n: u32) -> u64 {
    if n <= 1 {
        return n as u64;
    }
    let mut a: u64 = 0;
    let mut b: u64 = 1;
    for _ in 2..=n {
        let temp = a.wrapping_add(b);
        a = b;
        b = temp;
    }
    b
}
