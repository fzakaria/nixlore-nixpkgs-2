From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.fakeredis` is currently broken
Date: Wed, 26 Jan 2022 11:00:15 +0000
Message-ID: <156815.c1022090009@nixpkgs.nixlore.dev>
In-Reply-To: <156815@nixpkgs.nixlore.dev>
References: <156815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156815#issuecomment-1022090009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jamesls/fakeredis/pull/324 should fix that.

---

Also please use postPatch.
