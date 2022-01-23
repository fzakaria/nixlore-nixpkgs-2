From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Possible conversion of the nixpkgs manual from docbook to mdbook
Date: Sun, 23 Jan 2022 12:29:49 +0000
Message-ID: <156309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156309
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[mdBook](https://github.com/rust-lang/mdBook) is a manual generator that generates paged manuals. It is what is used by the [nix manual](https://nixos.org/manual/nix/stable/), and a large number of books in the Rust community.

As opposed to the [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/), which is one monolithic page, mdBook generates paged documentation which is much easier to read.

Is converting the nixpkgs documentation to mdBook desirable at this time? I certainly think that it would make the documentation more approachable and easier for beginners and advanced users alike to find what they're looking for.

I would be happy to have a look at doing this myself if people think it'd be like to get merged.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156309
