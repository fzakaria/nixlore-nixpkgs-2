From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pdoc3: 0.9.2 -> 0.10.0
Date: Fri, 24 Sep 2021 21:27:20 +0000
Message-ID: <135261.c926928969@nixpkgs.nixlore.dev>
In-Reply-To: <135261@nixpkgs.nixlore.dev>
References: <135261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135261#issuecomment-926928969
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failure is fixed (see https://github.com/pdoc3/pdoc/issues/355) but I don't particularly need this upgrade so I can just wait until the next release. If someone else needs this version, you can extract the patch in that issue to fix the test failure and include that in the upgrade.
