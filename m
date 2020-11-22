From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncoid: fix permissions without --no-sync-snap
Date: Sun, 22 Nov 2020 19:31:56 +0000
Message-ID: <104420.r536106850@nixpkgs.nixlore.dev>
In-Reply-To: <104420@nixpkgs.nixlore.dev>
References: <104420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104420#pullrequestreview-536106850
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thinking about this some more, I would rather test both with and without `--no-sync-snap`. I have implemented it here: https://github.com/lopsided98/nixpkgs/commit/7052ab7dbf34d5a81eb5caab0d9d80a7ba665fc6, if you want to pull it into this PR.
