From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser-qt5: replace qt5.qutebrowser
Date: Wed, 08 Nov 2023 05:43:36 +0000
Message-ID: <251671.c1801130190@nixpkgs.nixlore.dev>
In-Reply-To: <251671@nixpkgs.nixlore.dev>
References: <251671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251671#issuecomment-1801130190
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should mark `qt6Packages.qtbase` as `meta.broken` if `stdenv.buildPlatform != stdenv.hostPlatform`.

That can be done in a separate PR.
