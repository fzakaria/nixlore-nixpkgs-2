From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package "vistafonts" fails sha1 check
Date: Tue, 10 Nov 2020 10:30:58 +0000
Message-ID: <102450.c724614295@nixpkgs.nixlore.dev>
In-Reply-To: <102450@nixpkgs.nixlore.dev>
References: <102450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102450#issuecomment-724614295
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same/similar issue with ``nixos-rebuild``.

```
hash mismatch in fixed-output derivation '/nix/store/qq1ihlpzkdq2k5fbm1xv8g3xj97v0qd4-vista-fonts-1':
  wanted: sha256:1l27zg5jraa16zm11d3qz1w7m6f1ih3xy5avww454ylm50fw6z11
  got:    sha256:0cnvy7w18ga6m8sln7rzd9rbxzfx2b0ghl9m4pjzrmah5xfm5cn7
