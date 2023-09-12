From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Tue, 12 Sep 2023 17:46:50 +0000
Message-ID: <253203.r1622809316@nixpkgs.nixlore.dev>
In-Reply-To: <253203@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#pullrequestreview-1622809316
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

While I didn't test the actual game patching and running, I noticed that when opening the launcher, you get two error pop-up windows. This is not good.

Also, the `Changelog` and `News` tabs don't work (they display: "TLS/SSL support not available; install glib-networking").
