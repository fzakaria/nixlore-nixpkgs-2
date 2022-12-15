From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: fix build by using newer `rustc` and `nss`
Date: Thu, 15 Dec 2022 10:43:56 +0000
Message-ID: <206219.c1352875886@nixpkgs.nixlore.dev>
In-Reply-To: <206219@nixpkgs.nixlore.dev>
References: <206219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206219#issuecomment-1352875886
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We had nss updates stashed in `staging-22.05` for some reason.

Because it was bundled in a PR together with cacert and I was too tired to ask to split it up.
