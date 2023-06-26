From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: actually build and install the shared libraries version
Date: Mon, 26 Jun 2023 10:36:27 +0000
Message-ID: <237199.c1607184346@nixpkgs.nixlore.dev>
In-Reply-To: <237199@nixpkgs.nixlore.dev>
References: <237199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237199#issuecomment-1607184346
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting already?  I see regressions on Hydra:
 - https://hydra.nixos.org/build/225315851/nixlog/2/tail
 - https://hydra.nixos.org/build/225239845/nixlog/2/tail
 - https://hydra.nixos.org/build/225252783/nixlog/8/tail
 - https://hydra.nixos.org/build/225272946/nixlog/2/tail
