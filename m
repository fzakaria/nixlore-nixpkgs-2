From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.klein: don't test on multiple cores
Date: Wed, 08 Mar 2023 04:34:50 +0000
Message-ID: <220099.c1459442206@nixpkgs.nixlore.dev>
In-Reply-To: <220099@nixpkgs.nixlore.dev>
References: <220099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220099#issuecomment-1459442206
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 220099` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python311Packages.buildbot-full

  5 packages built:

- buildbot-full (python310Packages.buildbot-full)
- python310Packages.buildbot-plugins.badges
- python310Packages.klein
- python311Packages.buildbot-plugins.badges
- python311Packages.klein
