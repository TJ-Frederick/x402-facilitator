build-all:
  cd facilitator/ && cargo build
  cd crates/chains/x402-chain-eip155 && cargo build
  cd crates/chains/x402-chain-solana && cargo build
  cd crates/x402-types && cargo build

format-all:
  cd facilitator/ && cargo fmt
  cd crates/chains/x402-chain-eip155 && cargo fmt
  cd crates/chains/x402-chain-solana && cargo fmt
  cd crates/x402-types && cargo fmt

fmt-all: format-all

clippy-all:
  cd facilitator/ && cargo clippy
  cd crates/chains/x402-chain-eip155 && cargo clippy
  cd crates/chains/x402-chain-solana && cargo clippy
  cd crates/chains/x402-chain-aptos && cargo clippy
  cd crates/x402-types && cargo clippy

check-all:
  cd facilitator/ && cargo check --features full
  cd crates/chains/x402-chain-eip155 && cargo check --features full
  cd crates/chains/x402-chain-solana && cargo check --features full
  cd crates/chains/x402-chain-aptos && cargo check --features full
  cd crates/x402-types && cargo check --features full

test-all:
  cd facilitator/ && cargo test
  cd crates/chains/x402-chain-eip155 && cargo test
  cd crates/chains/x402-chain-solana && cargo test

# Protocol Compliance Tests
compliance-install:
  cd protocol-compliance && pnpm install

compliance-typecheck:
  cd protocol-compliance && pnpm typecheck

compliance-test-all: build-all
  cd protocol-compliance && pnpm test
