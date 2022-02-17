From: "shanoaice" <shanoaice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] v2raya: init at unstable-2022-02-06
Date: Thu, 17 Feb 2022 13:11:13 +0000
Message-ID: <158554.c1042934679@nixpkgs.nixlore.dev>
In-Reply-To: <158554@nixpkgs.nixlore.dev>
References: <158554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158554#issuecomment-1042934679
X-GitHub-Login: shanoaice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh by the way I have to use the unstable version of v2rayA because a small bug in yarn2nix causes the yarn.lock file in the release version to be unresolvable (it fails to resolve some packages that have a nlark mirror specified in the lock file). I asked the author to fix that and he did, but he considers this to be too minor to have a release for it.
