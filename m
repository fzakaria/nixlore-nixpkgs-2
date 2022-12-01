From: "unhammer" <unhammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `libvirt` fails to compile on `aarch64-darwin`
Date: Thu, 01 Dec 2022 12:31:01 +0000
Message-ID: <146534.c1333698235@nixpkgs.nixlore.dev>
In-Reply-To: <146534@nixpkgs.nixlore.dev>
References: <146534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146534#issuecomment-1333698235
X-GitHub-Login: unhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a general fix for the `building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format` error? I'm seeing this with https://discourse.nixos.org/t/fails-to-link-on-arm64-only-when-built-through-nix/23592/1 (this issue was the only one in nixpkgs that matched that string, sorry if I'm completely off base, I just have no idea where to go on this)
