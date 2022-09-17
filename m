From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] spatialite_tools: enable on darwin, fix cross-compilation
Date: Sat, 17 Sep 2022 22:43:34 +0000
Message-ID: <191706.c1250151114@nixpkgs.nixlore.dev>
In-Reply-To: <191706@nixpkgs.nixlore.dev>
References: <191706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191706#issuecomment-1250151114
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build freexl librttopo libspatialite readosm spatialite_tools

(same as automatic but without passthru tests which aren't all applicable to e.g. darwin aarch64)
