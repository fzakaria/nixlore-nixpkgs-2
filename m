From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita 5.0.2: fails to build
Date: Mon, 25 Apr 2022 07:25:53 +0000
Message-ID: <170091.c1108176187@nixpkgs.nixlore.dev>
In-Reply-To: <170091@nixpkgs.nixlore.dev>
References: <170091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170091#issuecomment-1108176187
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're attempting to build the older derivation.  And building it would fail.  Newer binaries are available: https://hydra.nixos.org/job/nixpkgs/trunk/krita.x86_64-linux
