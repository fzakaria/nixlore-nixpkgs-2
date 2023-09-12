From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millet: 0.13.1 -> 0.13.2
Date: Tue, 12 Sep 2023 09:25:00 +0000
Message-ID: <254679.c1715346481@nixpkgs.nixlore.dev>
In-Reply-To: <254679@nixpkgs.nixlore.dev>
References: <254679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254679#issuecomment-1715346481
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux (starts and prints log with `RUST_LOG=info`)
- [x] all depending packages build (VS Code extension, not tested if works)
- [x] no patches included
- [x] new `Cargo.lock` matches upstream
