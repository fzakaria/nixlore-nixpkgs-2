From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus: does not build reproducibly
Date: Fri, 21 Feb 2025 09:09:29 +0000
Message-ID: <230290.c2673991438@nixpkgs.nixlore.dev>
In-Reply-To: <230290@nixpkgs.nixlore.dev>
References: <230290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230290#issuecomment-2673991438
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the problem appears to persist (or at least does not seem to be fully fixed) on 1.5.31: https://reproducible.nixos.org/diffoscope/ibus-2ff53fe/

(I double-checked and this does not seem to be a regression; 1.5.29 on 33a869955a05 was also not reproducible)
