fn spell(number: u64) -> String {
    itoa::Buffer::new().format(number).to_owned()
}

fn main() {
    match std::env::args().nth(1).as_deref() {
        Some("--version") => println!("rotary-phone {}", env!("CARGO_PKG_VERSION")),
        Some(text) => match text.parse() {
            Ok(number) => println!("Dialing {}", spell(number)),
            Err(_) => {
                eprintln!("Not a number: {text}");
                std::process::exit(2);
            }
        },
        None => println!("Dialing {}", spell(42)),
    }
}

#[cfg(test)]
mod tests {
    #[test]
    fn spells_a_number() {
        assert_eq!(super::spell(42), "42");
    }
}
