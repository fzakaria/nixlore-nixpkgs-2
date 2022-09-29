From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.nixos.runTest: Return the test itself
Date: Thu, 29 Sep 2022 08:56:14 +0000
Message-ID: <193361.c1261977351@nixpkgs.nixlore.dev>
In-Reply-To: <193361@nixpkgs.nixlore.dev>
References: <193361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193361#issuecomment-1261977351
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Correcting a mistake I made when removing the test matrix code from #191540

I did not understand the impact of my correction. A real shame, because I've spent a lot of time assuring that the original PR didn't break anything (except the new `nixos/lib` `runTest` use case, which wasn't nearly as important...).
