From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [20.09] Build some KDE Applications with Qt 5.15
Date: Wed, 30 Sep 2020 00:14:34 +0000
Message-ID: <98657.c701060595@nixpkgs.nixlore.dev>
In-Reply-To: <98657@nixpkgs.nixlore.dev>
References: <98657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98657#issuecomment-701060595
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I'm getting the following error after the recent changes to KDE applications:
`error: undefined variable 'dolphin-plugins' at /Computer/nixpkgs/nixos/modules/services/x11/desktop-managers/plasma5.nix:284:11
(use '--show-trace' to show detailed location information)`
