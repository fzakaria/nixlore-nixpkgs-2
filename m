From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pbr: 5.8.0 -> 5.8.1
Date: Sat, 19 Feb 2022 22:58:48 +0000
Message-ID: <160792.c1046119721@nixpkgs.nixlore.dev>
In-Reply-To: <160792@nixpkgs.nixlore.dev>
References: <160792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160792#issuecomment-1046119721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pbr on python 3.9 builds, 3.10 requires gpgme which I have locally fixed because #155384 wasn't enough.
