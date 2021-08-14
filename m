From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt hooks run without bash context
Date: Sat, 14 Aug 2021 20:00:56 +0000
Message-ID: <98448.c898952875@nixpkgs.nixlore.dev>
In-Reply-To: <98448@nixpkgs.nixlore.dev>
References: <98448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98448#issuecomment-898952875
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I've slightly changed how I do this: https://github.com/cole-h/nixos-config/blob/61d17a3355288872e4b765ddce1700654a9accc8/hosts/scadrial/modules/libvirt/default.nix#L5-L16
