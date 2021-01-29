From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Fri, 29 Jan 2021 22:03:33 +0000
Message-ID: <109094.c770074732@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#issuecomment-770074732
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or use packages from `buildPackages` in `nativeBuildInputs`. Though exposing the tool as a package isn't a bad idea either.
