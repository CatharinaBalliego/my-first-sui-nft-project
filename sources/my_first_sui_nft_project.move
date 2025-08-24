

module my_first_sui_nft_project::my_nft;
    use sui::display;                   
    use std::string::{Self, String};
    use sui::package::{Self, Publisher};

    public struct MY_NFT has drop {}
    public struct MyNFT has key, store {
        id: UID,
        name: String,
        description: String,
        url: String
    }

    fun init(otw: MY_NFT, ctx: &mut TxContext) {
        let publisher = package::claim(otw, ctx);
        transfer::public_transfer(publisher, tx_context::sender(ctx));
    }

    entry fun mint(
        name: vector<u8>,
        description: vector<u8>,
        url: vector<u8>,
        ctx: &mut TxContext
    ) {

        let nft = MyNFT {
            id: object::new(ctx),
            name: string::utf8(name),
            description: string::utf8(description),
            url: string::utf8(url),
        };

        transfer::public_transfer(nft, tx_context::sender(ctx));
    }

    //Should be called only ONCE after contract is published
    //Requires publisher (acquired on init) to prove authority
    entry fun create_display(
        publisher: &Publisher,
        ctx: &mut TxContext
    ) {

        let mut display = display::new_with_fields<MyNFT>(
            publisher,
            vector[
                string::utf8(b"name"),
                string::utf8(b"description"),
                string::utf8(b"image_url")  
            ],
            vector[
                string::utf8(b"{name}"),
                string::utf8(b"{description}"),
                string::utf8(b"{url}") 
            ],
            ctx
        );


        display::update_version(&mut display);
        transfer::public_transfer(display, tx_context::sender(ctx));
    }



