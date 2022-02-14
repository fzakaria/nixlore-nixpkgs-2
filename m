From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lv2: reduce closure
Date: Mon, 14 Feb 2022 01:29:28 +0000
Message-ID: <159875.c1038531645@nixpkgs.nixlore.dev>
In-Reply-To: <159875@nixpkgs.nixlore.dev>
References: <159875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159875#issuecomment-1038531645
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 159875` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- audacity
- rkrlv2
- suil-qt5

  4 packages failed to build:

- audacity-gtk2 (audacity-gtk3)
- gxmatcheq-lv2
- gxplugins-lv2
- suil (suil-qt4)

  4 packages built:

- lilv
- lv2
- lvtk
- sratom
