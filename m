From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: remove trailing spaces
Date: Tue, 19 Jan 2021 07:37:10 +0000
Message-ID: <109911.c762659736@nixpkgs.nixlore.dev>
In-Reply-To: <109911@nixpkgs.nixlore.dev>
References: <109911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109911#issuecomment-762659736
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't there code/tests that deliberately need trailing whitespace as well? I did a similar treewide PR and recall that.

**Edit**: that file is `nixos/tests/systemd-networkd-vrf.nix`
