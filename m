From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {lib,}ktorrent: move to pkgs/application/kde
Date: Sat, 26 Feb 2022 07:57:31 +0000
Message-ID: <161873.c1051787410@nixpkgs.nixlore.dev>
In-Reply-To: <161873@nixpkgs.nixlore.dev>
References: <161873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161873#issuecomment-1051787410
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/applications/kde` is meant for applications distributed as part of what was previously "KDE Applications" and is now "KDE Gear". Essentially, if the source isn't part of those scheduled releases, it doesn't belong there.
