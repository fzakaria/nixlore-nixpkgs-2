From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.h11: 0.13.0 -> 0.14.0
Date: Fri, 18 Nov 2022 12:26:33 +0000
Message-ID: <201733.r1186009288@nixpkgs.nixlore.dev>
In-Reply-To: <201733@nixpkgs.nixlore.dev>
References: <201733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201733#pullrequestreview-1186009288
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

httpcore 0.16.0 supports h11 0.14.0, so I'm not sure why you're hacking around potentially incompatible version ranges.
