From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fnott: 1.3.0 -> 1.4.0
Date: Sat, 08 Apr 2023 11:28:15 +0000
Message-ID: <225224.c1500871564@nixpkgs.nixlore.dev>
In-Reply-To: <225224@nixpkgs.nixlore.dev>
References: <225224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225224#issuecomment-1500871564
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [LiGurOS](https://repology.org/repository/liguros_stable) gentoo overlay does list both licenses: https://gpo.zugaina.org/Overlays/guru/gui-apps/fnott, maybe the other (big) distributions just did not pay enough attention as we did. And as seen in https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=982145#74, the bundled copy of nanosvg is supposed to be listed in `debian/copyright`.
