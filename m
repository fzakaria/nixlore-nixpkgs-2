From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Debian package states that sandbox must equal false for it to work on Debian but issue does not exist
Date: Thu, 04 Jul 2024 14:49:20 +0000
Message-ID: <250382.c2209166906@nixpkgs.nixlore.dev>
In-Reply-To: <250382@nixpkgs.nixlore.dev>
References: <250382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250382#issuecomment-2209166906
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> […] Now, all packages I checked work on Debian with sandboxing.

Thank you for your research; was going crazy when researching build-issues reported by Debian-based colleagues trying to run unit-tests executed against an ephemeral postgres…

All I could respond was "works on my machine", which is precisely the phrase we wanted to eliminate by adopting nix…
