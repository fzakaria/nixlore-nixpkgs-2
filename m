From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] charliecloud: 0.12 -> 0.18
Date: Fri, 28 Aug 2020 11:38:33 +0000
Message-ID: <95888.rc479174114@nixpkgs.nixlore.dev>
In-Reply-To: <95888.rc478623868@nixpkgs.nixlore.dev>
References: <95888@nixpkgs.nixlore.dev> <95888.rc478623868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95888#discussion_r479174114
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/charliecloud/test.sh b/pkgs/applications/virtualization/charliecloud/test.sh
> @@ -0,0 +1,42 @@
> +#/bin/env bash

Okay! I wrote the test. I used `dockerTools.examples.nix` as a base image. Hope this is fine.
