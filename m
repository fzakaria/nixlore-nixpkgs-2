From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch python-gnupg to fix tests on aarch64
Date: Wed, 10 Mar 2021 04:37:03 +0000
Message-ID: <107418.c794863685@nixpkgs.nixlore.dev>
In-Reply-To: <107418@nixpkgs.nixlore.dev>
References: <107418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107418#issuecomment-794863685
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, I was able to reproduce it on python36Packages, but python37 and python38 don't seem to have this issue.
