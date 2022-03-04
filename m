From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to update system with home-manager and `podman`
Date: Fri, 04 Mar 2022 02:07:43 +0000
Message-ID: <162694.c1058754826@nixpkgs.nixlore.dev>
In-Reply-To: <162694@nixpkgs.nixlore.dev>
References: <162694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162694#issuecomment-1058754826
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH, would have expected this bug to have been filed against `home-manager` first as `nix-build -A podman` worked fine.

I'd suggest doing so anyway as it is a bit surprising that `home-manager` behaves differently.
