From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfsUnstable: 2.1.12 -> 2.2.0-rc2
Date: Fri, 28 Jul 2023 14:57:48 +0000
Message-ID: <245330.c1655839671@nixpkgs.nixlore.dev>
In-Reply-To: <245330@nixpkgs.nixlore.dev>
References: <245330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245330#issuecomment-1655839671
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think getting an rc is risky considering that zfsUnstable used to point to the staging branch commits which don't even have a proper release.

As a zfsUnstable user I'd rather have this point to 2.2.0-rc.3 so that I can securely use it with a 6.4 kernel than have it be a stable version even when it explicitly says **unstable** in its name.
