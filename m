From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] torchdata-bin: init at 0.4.1
Date: Sun, 21 Aug 2022 18:46:50 +0000
Message-ID: <187779.rc950885492@nixpkgs.nixlore.dev>
In-Reply-To: <187779.patch.734af39e6148@nixpkgs.nixlore.dev>
References: <187779@nixpkgs.nixlore.dev> <187779.patch.734af39e6148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187779#discussion_r950885492
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchdata/binary-hashes.nix b/pkgs/development/python-modules/torchdata/binary-hashes.nix
> @@ -0,0 +1,66 @@
> +# Warning: Need to update at the same time as pytorch-bin
> +#
> +# Precompiled wheels can be found at:
> +# https://pypi.org/project/torchdata/#files

Normally I would try and get this from https://download.pytorch.org/ but I couldn't find it there
