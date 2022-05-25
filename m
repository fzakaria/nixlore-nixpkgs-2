From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_18: fix pkgsCross.raspberryPi.pkgsBuildHost.go_1_18
Date: Wed, 25 May 2022 21:12:01 +0000
Message-ID: <174612.c1137852776@nixpkgs.nixlore.dev>
In-Reply-To: <174612@nixpkgs.nixlore.dev>
References: <174612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174612#issuecomment-1137852776
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just using strictDeps instead of removing the libc conditionals doesn't have that warning
