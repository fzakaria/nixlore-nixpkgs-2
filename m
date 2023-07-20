From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pipInstallFlags to all pip install invocations in python hooks
Date: Thu, 20 Jul 2023 12:04:28 +0000
Message-ID: <244444.r1539103069@nixpkgs.nixlore.dev>
In-Reply-To: <244444@nixpkgs.nixlore.dev>
References: <244444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244444#pullrequestreview-1539103069
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Also, I this this PR triggers many rebuilds, so I'd make it target branch `python-updates` that is worked on in https://github.com/NixOS/nixpkgs/pull/244135 . We could also ask @SuperSandro2000 for a review.
