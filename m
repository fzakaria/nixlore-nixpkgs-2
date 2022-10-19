From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Wed, 19 Oct 2022 08:58:41 +0000
Message-ID: <196624.r1147138312@nixpkgs.nixlore.dev>
In-Reply-To: <196624@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#pullrequestreview-1147138312
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There is no need for removing `polymc` and replacing it in my opinion, marking it as insecure is sufficient. We don't want to patronize our users, we just want to make them aware of the situation. It is up to them whether they trust the remaining developers and want to continue `polymc` or not.
