From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libressl: 3.2.5 -> 3.4.0, enable tests, add patch for CVE-2021-41581
Date: Sun, 17 Oct 2021 20:14:28 +0000
Message-ID: <139545.c945187788@nixpkgs.nixlore.dev>
In-Reply-To: <139545@nixpkgs.nixlore.dev>
References: <139545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139545#issuecomment-945187788
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps I will (though I would have thought being a maintainer of an ssl library was a punishment reserved only for a slightly deeper circle of hell...)

Right now I will look at getting the patch to 21.05 though

(damnit I introduced an unused `fetchpatch` argument in this)
