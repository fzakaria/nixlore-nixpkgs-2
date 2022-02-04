From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nvidia=5Fx11:_495.46_=E2=86=92_510.47.03?=
Date: Fri, 04 Feb 2022 08:21:40 +0000
Message-ID: <157747.c1029751885@nixpkgs.nixlore.dev>
In-Reply-To: <157747@nixpkgs.nixlore.dev>
References: <157747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157747#issuecomment-1029751885
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah okay, I see. I guess it's correct then, although not really intuitive. Maybe we should add a `latest` alias (similar to `production`) which always selects the latest greatest version - which is the behavior that I wanted when I switched to the beta drivers.
