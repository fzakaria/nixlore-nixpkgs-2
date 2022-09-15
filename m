From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-09-15
Date: Thu, 15 Sep 2022 20:43:36 +0000
Message-ID: <191339.c1248604836@nixpkgs.nixlore.dev>
In-Reply-To: <191339@nixpkgs.nixlore.dev>
References: <191339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191339#issuecomment-1248604836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  ATM even -small channel wouldn't build, due to some pythonPackages regressions:
>       [hydra.nixos.org/eval/1780800#tabs-still-fail](https://hydra.nixos.org/eval/1780800#tabs-still-fail)

thats most likely based on https://github.com/NixOS/nixpkgs/commit/13bb0f49f7afe8296452d70e7782ac1d67b064da which is going to be fixed by https://github.com/NixOS/nixpkgs/pull/191333
