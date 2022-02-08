From: "alexjp" <alexjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kde/plasma5: 5.23.5 -> 5.24.0
Date: Tue, 08 Feb 2022 23:00:01 +0000
Message-ID: <158716.c1033146273@nixpkgs.nixlore.dev>
In-Reply-To: <158716@nixpkgs.nixlore.dev>
References: <158716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158716#issuecomment-1033146273
X-GitHub-Login: alexjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only issue is [bug-449432](https://bugs.kde.org/show_bug.cgi?id=449432), which already seems to be present in 5.23, if anyone has any clue what may be causing that.

it should be fixed in the next version of frameworks.

kde frameworks 5.90 and plasma 5.24 -> it happens.
kde frameworks and plasma git -> it does not happen.

somewhere along the way in git, it was fixed.
