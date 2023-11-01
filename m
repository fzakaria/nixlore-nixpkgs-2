From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: build and include documentation
Date: Wed, 01 Nov 2023 10:40:23 +0000
Message-ID: <260887.c1788743774@nixpkgs.nixlore.dev>
In-Reply-To: <260887@nixpkgs.nixlore.dev>
References: <260887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260887#issuecomment-1788743774
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not. Running the same inside a Nix shell with `yelp` does not work either. Relevant log output:
```
* 11:38:34 ERROR <gnc.gui> [gnc_gnome_help()] Operation not supported
```
