From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-haystack: fix build
Date: Fri, 10 Nov 2023 15:20:15 +0000
Message-ID: <222404.c1805926015@nixpkgs.nixlore.dev>
In-Reply-To: <222404@nixpkgs.nixlore.dev>
References: <222404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222404#issuecomment-1805926015
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests were disabled in https://github.com/nixos/nixpkgs/commit/7a56f3863fad43458141dbafff68679a056ad561, however the change to pytestCheckHook and re-enabling at least some tests would still be welcome.
