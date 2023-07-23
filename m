From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutar: 1.34 -> 1.35
Date: Sun, 23 Jul 2023 06:16:48 +0000
Message-ID: <244293.c1646757320@nixpkgs.nixlore.dev>
In-Reply-To: <244293@nixpkgs.nixlore.dev>
References: <244293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244293#issuecomment-1646757320
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build on `*-darwin`.  At least on 23.05, but I don't expect it would differ.
  - https://hydra.nixos.org/build/228724258/nixlog/2/tail
  - https://hydra.nixos.org/build/228711328/nixlog/2/tail
