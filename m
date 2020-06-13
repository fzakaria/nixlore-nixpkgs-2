From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-rerunfailures: 8.0 -> 9.0
Date: Sat, 13 Jun 2020 12:38:56 +0000
Message-ID: <89514.c643618067@nixpkgs.nixlore.dev>
In-Reply-To: <89514@nixpkgs.nixlore.dev>
References: <89514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89514#issuecomment-643618067
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer

Is there any reason to not (also) merge this to `master`? It's tested and it fixes a build failure that blocks another package (`xonsh`), than IMHO shouldn't have to wait until `python-unstable` is being merged to `master`, even if that were soon.
