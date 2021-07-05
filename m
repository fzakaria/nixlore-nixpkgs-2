From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lmnotify: 0.0.4 -> 0.0.6
Date: Mon, 05 Jul 2021 23:40:46 +0000
Message-ID: <128982.c874370030@nixpkgs.nixlore.dev>
In-Reply-To: <128982@nixpkgs.nixlore.dev>
References: <128982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128982#issuecomment-874370030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats the diff of the two versions https://github.com/keans/lmnotify/compare/e21feb615c13eda12534b3de884bf73ea15736b2...master

The package did not receive any commit since 3 years. I think it should be safe to update it. If home-assistant requires an older version to pass tests we can always pin it.
