From: "rimmington" <rimmington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bisected Regression: Bismuth Broken
Date: Tue, 07 Jun 2022 04:08:24 +0000
Message-ID: <171318.c1148171968@nixpkgs.nixlore.dev>
In-Reply-To: <171318@nixpkgs.nixlore.dev>
References: <171318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171318#issuecomment-1148171968
X-GitHub-Login: rimmington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else who stumbles across this: `trash ~/.cache/{k*,plasma*}` fixed this issue for me, so give that a shot.
