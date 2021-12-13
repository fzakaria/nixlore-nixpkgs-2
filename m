From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.cubical: 0.3pred5030a9 -> 0.3post9bedca9
Date: Mon, 13 Dec 2021 12:07:37 +0000
Message-ID: <147823.c992413157@nixpkgs.nixlore.dev>
In-Reply-To: <147823@nixpkgs.nixlore.dev>
References: <147823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147823#issuecomment-992413157
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `post` postfix was a misnomer, since corrected.

The `prexxxxxxx` indicates that version 0.4 has not yet been released and that we are referencing the pre-release version with the specified Git commit. I just copied what we had before :-)

In a couple minutes I'll force-push a new commit, rebased to current nixpkgs master and targeting the lastest cubical HEAD.
