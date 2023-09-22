From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uwufetch: Aborts with buffer overflow
Date: Fri, 22 Sep 2023 03:26:54 +0000
Message-ID: <256531.c1730751501@nixpkgs.nixlore.dev>
In-Reply-To: <256531@nixpkgs.nixlore.dev>
References: <256531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256531#issuecomment-1730751501
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly it only crashes on my system when using `nix-shell`.
`nix shell` & `nix run` work fine
