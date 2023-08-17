From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: fix cross
Date: Thu, 17 Aug 2023 04:21:13 +0000
Message-ID: <227900.c1681589830@nixpkgs.nixlore.dev>
In-Reply-To: <227900@nixpkgs.nixlore.dev>
References: <227900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227900#issuecomment-1681589830
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. I think the commit title should refer to `libsForQt5.qtbase`

Done.

> * on the PR branch, it gets further in the build process but seems to require

Rebased on top of #220315.

> merged into staging via `nixpkgs-review`, some unrelated dependency-of-a-dependency fails

Fixed a merge conflict.
