From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeekboard: 1.17 -> 1.20
Date: Sun, 14 Aug 2022 12:17:24 +0000
Message-ID: <184813.c1214358675@nixpkgs.nixlore.dev>
In-Reply-To: <184813@nixpkgs.nixlore.dev>
References: <184813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184813#issuecomment-1214358675
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ofborg failed with [...]

I'm confused how this error occurred. I had updated the cargoDeps hash, but it seems that hash was now wrong?

Regardless, I've now updated the cargoDeps hash again, and the build now succeeds.
