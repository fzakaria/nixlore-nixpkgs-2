From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tortoisehg: added smoke test for thg
Date: Sun, 23 Jan 2022 10:18:15 +0000
Message-ID: <156146.r860302526@nixpkgs.nixlore.dev>
In-Reply-To: <156146@nixpkgs.nixlore.dev>
References: <156146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156146#pullrequestreview-860302526
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.
As expected, the check phase fails with mercurial 5.9 and passes with 6.0.

https://github.com/NixOS/nixpkgs/pull/155636 should be merged first.

CC @lukegb

Reviewed-by: pacien <pacien@users.noreply.github.com>
