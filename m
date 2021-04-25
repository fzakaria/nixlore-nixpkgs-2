From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.robotframework: 4.0 -> 4.0.1
Date: Sun, 25 Apr 2021 17:42:28 +0000
Message-ID: <120605.c826361303@nixpkgs.nixlore.dev>
In-Reply-To: <120605@nixpkgs.nixlore.dev>
References: <120605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120605#issuecomment-826361303
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems the zip-file from PyPi excludes several directories, `utest` being one of them.

Then we should use `fetchFromGitHub`.
