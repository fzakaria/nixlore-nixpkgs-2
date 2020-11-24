From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: support --extra-substituters
Date: Tue, 24 Nov 2020 16:10:44 +0000
Message-ID: <104779.c733078445@nixpkgs.nixlore.dev>
In-Reply-To: <104779@nixpkgs.nixlore.dev>
References: <104779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104779#issuecomment-733078445
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't `--option extra-substituters ...` work? For maintainability, I don't know if we should duplicate all the Nix configuration options in `nixos-rebuild`...
