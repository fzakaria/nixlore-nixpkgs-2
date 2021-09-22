From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Fix several NixOS errors in Hydra evaluation
Date: Wed, 22 Sep 2021 15:11:00 +0000
Message-ID: <138918.c925024310@nixpkgs.nixlore.dev>
In-Reply-To: <138918@nixpkgs.nixlore.dev>
References: <138918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138918#issuecomment-925024310
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.  aarch64-linux, most likely; we have successful ones, e.g. https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.installer.simpleUefiGrubSpecialisation.aarch64-linux
4.  Yes, official NixPkgs should be without IFD, at least on normal evaluations.
