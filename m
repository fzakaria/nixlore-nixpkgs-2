From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Nightly is missing a library
Date: Mon, 22 Jun 2020 22:09:58 +0000
Message-ID: <91314.c647794292@nixpkgs.nixlore.dev>
In-Reply-To: <91314@nixpkgs.nixlore.dev>
References: <91314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91314#issuecomment-647794292
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is where we add `patchelf`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
