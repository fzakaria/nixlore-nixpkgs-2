From: "mediocregopher" <mediocregopher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: namcap
Date: Mon, 17 Jun 2024 11:17:24 +0000
Message-ID: <241911.c2173115249@nixpkgs.nixlore.dev>
In-Reply-To: <241911@nixpkgs.nixlore.dev>
References: <241911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241911#issuecomment-2173115249
X-GitHub-Login: mediocregopher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also took a stab at this, using @SamLukeYes 's work as a base, but was also unable to make it work. Nevertheless, if someone more capable than me is feeling brave, this would be a great addition for those of us using nix to build Arch packages. It would allow adding an automatic check to ensure a package is well-formed prior to releasing it, without the builder needing to be running Arch.
