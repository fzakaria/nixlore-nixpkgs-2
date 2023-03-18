From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywlroots: revert to pywlroots 0.15.24
Date: Sat, 18 Mar 2023 10:45:15 +0000
Message-ID: <221793.c1474809622@nixpkgs.nixlore.dev>
In-Reply-To: <221793@nixpkgs.nixlore.dev>
References: <221793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221793#issuecomment-1474809622
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you add `qtile` to `passthru.tests` like what was done in <https://github.com/NixOS/nixpkgs/pull/217187/files#diff-9106a1bea87269e98c8dd061213c559464b928f97251797077cc9b7dd75ff854R33-R36> for another package to help avoid them getting out of sync? (I'm not sure it would have helped here though)
