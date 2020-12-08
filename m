From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlclient: init at 4.12.0
Date: Tue, 08 Dec 2020 10:34:31 +0000
Message-ID: <106052.c740536291@nixpkgs.nixlore.dev>
In-Reply-To: <106052@nixpkgs.nixlore.dev>
References: <106052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106052#issuecomment-740536291
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what it's worth, but this has got it working for me. I copied the default.nix to my machine and imported it using `pkgs.callPackage`, and it just works! Thank you very much!
