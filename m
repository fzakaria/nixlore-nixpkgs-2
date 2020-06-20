From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3: improve cross-compilation of extension modules, fixes #91171
Date: Sat, 20 Jun 2020 16:06:16 +0000
Message-ID: <91178.c647014161@nixpkgs.nixlore.dev>
In-Reply-To: <91178@nixpkgs.nixlore.dev>
References: <91178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91178#issuecomment-647014161
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downside of this approach is that it only works in a `nix-build` or `nix-shell`.
