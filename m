From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.10-19 -> 7.0.10-25
Date: Mon, 03 Aug 2020 18:44:24 +0000
Message-ID: <94596.r460259144@nixpkgs.nixlore.dev>
In-Reply-To: <94596@nixpkgs.nixlore.dev>
References: <94596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94596#pullrequestreview-460259144
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Binaries work, downstream dependencies build:

Result of `nixpkgs-review pr 94596` [1](https://github.com/Mic92/nixpkgs-review)

  13 package built:
- imagemagick7
  - imagemagick7Big
  - imagemagick7_light
  - paperless
  - python27Packages.SQLAlchemy-ImageAttach
  - python27Packages.Wand
  - python37Packages.SQLAlchemy-ImageAttach
  - python37Packages.Wand
  - python38Packages.SQLAlchemy-ImageAttach
  - python38Packages.Wand
  - vapoursynth
  - vapoursynth-editor
  - vapoursynth-mvtools

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
