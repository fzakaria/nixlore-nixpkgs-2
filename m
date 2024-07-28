From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fnm doesn't work without steam-run
Date: Sun, 28 Jul 2024 14:11:48 +0000
Message-ID: <202401.c2254533705@nixpkgs.nixlore.dev>
In-Reply-To: <202401@nixpkgs.nixlore.dev>
References: <202401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202401#issuecomment-2254533705
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me it seems like a broken package if it doesn't work unless you implement some workaround that is not documented anywhere (spent non-trivial amount of time by figuring out why it's broken and how to fix it).

Is it at least possible to add some "installation notes" into the official nixpkgs package search [here](https://search.nixos.org/packages?channel=24.05&show=fnm&from=0&size=50&sort=relevance&type=packages&query=Fnm)?

Do you know whether this was already discussed somewhere (I was not able to find it)? This probably is cross-package issue that is not specific to fnm.
