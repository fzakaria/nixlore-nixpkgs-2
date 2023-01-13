From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build OSX Cocoa application with go_1_{18,19} will failed
Date: Fri, 13 Jan 2023 18:37:05 +0000
Message-ID: <210558.c1382235372@nixpkgs.nixlore.dev>
In-Reply-To: <210558@nixpkgs.nixlore.dev>
References: <210558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210558#issuecomment-1382235372
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work with `pkgs.darwin.apple_sdk_11_0.stdenv.mkDerivation` and `darwin.apple_sdk_11_0.frameworks`?
