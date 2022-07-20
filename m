From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycc: unstable-2021-10-09 -> 0.9.27+date=2022-01-11
Date: Wed, 20 Jul 2022 10:55:09 +0000
Message-ID: <154980.c1190128958@nixpkgs.nixlore.dev>
In-Reply-To: <154980@nixpkgs.nixlore.dev>
References: <154980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154980#issuecomment-1190128958
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at the change/pr and while I haven't tested it I doubt `unstable-xxxx-xx-xx` would be accepted by clang ld either so in #181990 I put it back to the `0.9.27+date=xxxx-xx-xx` format + the cleaner
