From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] meson: 0.61.2 -> 0.63.0
Date: Thu, 11 Aug 2022 00:07:40 +0000
Message-ID: <171069.r1069067671@nixpkgs.nixlore.dev>
In-Reply-To: <171069@nixpkgs.nixlore.dev>
References: <171069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171069#pullrequestreview-1069067671
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

no build regressions `pkgsCross.aarch64-multiplatform.networkmanager pkgsCross.aarch64-multiplatform.sway`

`pkgsCross.aarch64-multiplatform.gnome.gnome-desktop` still builds when this pr is applied on top of https://github.com/NixOS/nixpkgs/pull/185097

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
