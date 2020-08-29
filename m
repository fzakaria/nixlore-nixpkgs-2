From: "rendeko" <rendeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Hydrus Network
Date: Sat, 29 Aug 2020 20:37:08 +0000
Message-ID: <96572.c683339358@nixpkgs.nixlore.dev>
In-Reply-To: <96572@nixpkgs.nixlore.dev>
References: <96572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96572#issuecomment-683339358
X-GitHub-Login: rendeko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad someone else is interested! I managed to get a decent nix-shell going by just installing every package with pip3 in postShellHook, but Qt was struggling to find libraries and the method to wrap Qt apps for packages just makes no sense to me.

Any method of it working would be amazing as its current use is in my Windows VM.
