From: "quinn-dougherty" <quinn-dougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error on executing binary file: No such file or directory
Date: Wed, 03 Aug 2022 21:53:57 +0000
Message-ID: <107375.c1204525431@nixpkgs.nixlore.dev>
In-Reply-To: <107375@nixpkgs.nixlore.dev>
References: <107375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107375#issuecomment-1204525431
X-GitHub-Login: quinn-dougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I work with the information in this issue a lot! It was extremely helpful. See my [solution for setting up rescript, ppx, and gentype](https://github.com/quantified-uncertainty/squiggle/blob/develop/nixos.sh) 

One thing I can't do in a particular [flake](https://github.com/quinn-dougherty/squiggle/blob/develop/flake.nix) is when I get `> patchelf: missing ELF header`. Any idea what's going on here? There isn't much when you google.
