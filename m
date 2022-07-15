From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.hypothesis: run tests
Date: Fri, 15 Jul 2022 10:51:52 +0000
Message-ID: <181518.c1185426884@nixpkgs.nixlore.dev>
In-Reply-To: <181518@nixpkgs.nixlore.dev>
References: <181518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181518#issuecomment-1185426884
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs a rebase after my changes to pytest/pytest-async and the latest hypothesis update that introduced a dependency on exceptiongroup. Will push my changes to python-updates shortly.
