From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc 1.55.0 intermittently crashes with SIGABRT while compiling the bitfield crate on macOs Monterey
Date: Mon, 08 Nov 2021 06:03:19 +0000
Message-ID: <144704.c962837592@nixpkgs.nixlore.dev>
In-Reply-To: <144704@nixpkgs.nixlore.dev>
References: <144704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144704#issuecomment-962837592
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some other Rust packages that crash with SIGABRT: `nix-template`, `clap`. https://github.com/NixOS/nixpkgs/pull/144197#pullrequestreview-799714788
