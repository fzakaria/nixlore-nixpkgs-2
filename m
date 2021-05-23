From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: validate kresd extraConfig syntax at build time
Date: Sun, 23 May 2021 15:12:45 +0000
Message-ID: <124155.c846578686@nixpkgs.nixlore.dev>
In-Reply-To: <124155@nixpkgs.nixlore.dev>
References: <124155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124155#issuecomment-846578686
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also expect that with the new format, approach like `lib.toYAML { /*all config in nix attrsets*/ }` will be more comfortable for many Nixers.
