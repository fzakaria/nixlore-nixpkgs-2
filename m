From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv_img_conv: init at 0.4.0
Date: Wed, 07 Dec 2022 04:01:18 +0000
Message-ID: <204924.c1340341275@nixpkgs.nixlore.dev>
In-Reply-To: <204924@nixpkgs.nixlore.dev>
References: <204924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204924#issuecomment-1340341275
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you attempt to package this with `buildNpmPackage`, please? See [here](https://github.com/NixOS/nixpkgs/blob/9c879bacaffa974bcbeb60de15b0cb55ef3832a2/pkgs/development/tools/ansible-language-server/default.nix) for an example, and you can find more by searching the tree.

Let me know if there's anything you're stuck on, and I'd be happy to help.

Thanks!
