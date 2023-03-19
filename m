From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.hypothesis: run tests
Date: Sun, 19 Mar 2023 20:40:42 +0000
Message-ID: <181518.c1475391005@nixpkgs.nixlore.dev>
In-Reply-To: <181518@nixpkgs.nixlore.dev>
References: <181518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181518#issuecomment-1475391005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just click ignore whitespace changes https://github.com/NixOS/nixpkgs/pull/181518/files?w=1

I've updated the description and commit message because basically at this point we just run tests in passthru.

There is no refactoring or reshuffling happening, except the sourceRoot change and the necessary changes to run tests and git is not trying hard enough to find the smallest possible change.
