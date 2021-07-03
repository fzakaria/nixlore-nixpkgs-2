From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cataclysm-dda: 0.E-3 -> 0.F, cataclysm-dda-git: 2020-12-09 -> 2021-07-03
Date: Sat, 03 Jul 2021 18:15:28 +0000
Message-ID: <129150.c873448249@nixpkgs.nixlore.dev>
In-Reply-To: <129150@nixpkgs.nixlore.dev>
References: <129150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129150#issuecomment-873448249
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like x86_64-darwin is failing because it can't figure out `OSX_MIN`, but I'm not quite sure what that would that should be set to, or how else to fix it.
