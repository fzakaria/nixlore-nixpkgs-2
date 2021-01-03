From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beets: 1.4.9 -> unstable-2020-12-22
Date: Sun, 03 Jan 2021 11:39:46 +0000
Message-ID: <108275.c753604202@nixpkgs.nixlore.dev>
In-Reply-To: <108275@nixpkgs.nixlore.dev>
References: <108275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108275#issuecomment-753604202
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar My goal with this PR is to get `beets` master working and in an acceptable state, not to undertake an overhaul of the drv. While I agree that it's needed, it's for a separate PR.

Of course, but some of the sed commands are not updated and in fact they do nothing. I pushed a fixup commit, which I'd like you to review :).
