use dep::ecrecover::ecrecover;

fn main(
    pub_key_x: [u8; 32],
    pub_key_y: [u8; 32],
    signature: [u8; 64], //generally 65 bytes but we dont need the v which is 1b hence 64b is okay. r - 32b, s - 32b
    hashed_message: [u8; 32],
    expected_address: Field,
) {
    assert(signature.len() == 64, "Invalid signature length");

    assert(expected_address != Field::from(0), "invalid expected address");

    let address = ecrecover(pub_key_x, pub_key_y, signature, hashed_message);

    assert(address == expected_address, "Address does not match expected value");
}

// #[test]
// fn test_main() {
//     main(1, 2);

//     // Uncomment to make test fail
//     // main(1, 1);
// }

//to verify on chain, we use keccak since its more optmized for onchain actions unlike poseidon which is optimized for zk
//bb write_vk --oracle_hash keccak -b ./target/zk_signer.json -o ./target  -> generate vk for onchain contract
//bb write_solidity_verifier -k ./target/vk -o ./target/Verifier.sol
