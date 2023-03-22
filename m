From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gptfdisk: fix darwin build
Date: Wed, 22 Mar 2023 17:18:40 +0000
Message-ID: <222514.c1479968026@nixpkgs.nixlore.dev>
In-Reply-To: <222514@nixpkgs.nixlore.dev>
References: <222514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222514#issuecomment-1479968026
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 222514` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
- exaile
- mate.mate-utils
- udiskie
- udiskie.dist
- zpool-auto-expand-partitions

  1 package built:

- gptfdisk
