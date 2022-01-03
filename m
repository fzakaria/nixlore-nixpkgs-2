From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvlc-3.0.16: fails to build on `nixpkgs-unstable`, affects KDE Plasma 5
Date: Mon, 03 Jan 2022 01:56:35 +0000
Message-ID: <153284.c1003831266@nixpkgs.nixlore.dev>
In-Reply-To: <153284@nixpkgs.nixlore.dev>
References: <153284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153284#issuecomment-1003831266
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bisects to https://github.com/NixOS/nixpkgs/pull/153140
