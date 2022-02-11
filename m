From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: fix for darwin sandbox
Date: Fri, 11 Feb 2022 15:42:51 +0000
Message-ID: <151247.c1036346325@nixpkgs.nixlore.dev>
In-Reply-To: <151247@nixpkgs.nixlore.dev>
References: <151247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151247#issuecomment-1036346325
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl `nix-build --sandbox . -A tzdata` runs fine on x86_64-linux.
