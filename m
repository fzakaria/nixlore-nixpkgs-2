From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 4.208.0 -> 5.264.1
Date: Wed, 05 Apr 2023 12:22:41 +0000
Message-ID: <224795.c1497399075@nixpkgs.nixlore.dev>
In-Reply-To: <224795@nixpkgs.nixlore.dev>
References: <224795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224795#issuecomment-1497399075
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to package [libdovi](https://crates.io/crates/dolby_vision) but it seems to be using `cargo-c` which I don't know how to use properly as it isn't common in nixpkgs, I asked for help in the Rust Nix Matrix room, in the meantime I drafted this PR.
