From: "ShivanshuKantPrasad" <ShivanshuKantPrasad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix gmic-qt 3.2.0 build
Date: Mon, 06 Feb 2023 05:33:00 +0000
Message-ID: <212563.c1418543583@nixpkgs.nixlore.dev>
In-Reply-To: <212563@nixpkgs.nixlore.dev>
References: <212563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212563#issuecomment-1418543583
X-GitHub-Login: ShivanshuKantPrasad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PowerUser64 Install the build from an older version of nixpkgs where the package you want still builds properly. The version in `22.11` branch should be building properly.

For Flakes: https://nixos.wiki/wiki/Flakes#Importing_packages_from_multiple_channels
For Non-Flake: https://lazamar.co.uk/nix-versions/
