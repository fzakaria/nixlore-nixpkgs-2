From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: 3.1.0 -> 3.1.1
Date: Thu, 07 Jul 2022 14:47:29 +0000
Message-ID: <180540.r1031708178@nixpkgs.nixlore.dev>
In-Reply-To: <180540@nixpkgs.nixlore.dev>
References: <180540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180540#pullrequestreview-1031708178
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Given https://github.com/fastly/cli/pull/588 has been merged and included in this release I think we can get advantage of that instead of setting the go version -- which still works, but I think we can improve that --.

cc/ @06kellyjac @bdd @shyim
