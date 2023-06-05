From: "Brawl345" <Brawl345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffsend segfaults after upload
Date: Mon, 05 Jun 2023 19:28:31 +0000
Message-ID: <235936.c1577357354@nixpkgs.nixlore.dev>
In-Reply-To: <235936@nixpkgs.nixlore.dev>
References: <235936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235936#issuecomment-1577357354
X-GitHub-Login: Brawl345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with Rust, I just ran `nix run nixpkgs#cargo -- build --release` in the ffsend git directory and it "just worked" so whichever version is currently in nixpkgs (at least on macOS). I haven't installed Rust on my machine.
