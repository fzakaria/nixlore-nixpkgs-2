From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgewars: Disable autoupdate on darwin to fix build
Date: Mon, 19 Sep 2022 13:39:17 +0000
Message-ID: <191699.c1251035480@nixpkgs.nixlore.dev>
In-Reply-To: <191699@nixpkgs.nixlore.dev>
References: <191699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191699#issuecomment-1251035480
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I also can't test or fix this since I don't have Darwin either. I would propose to disable builds for Darwin for now. We should also disable the autoupdate in nixpkgs. :+1:
