From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r2modman: fixes
Date: Tue, 12 Sep 2023 07:04:08 +0000
Message-ID: <254668.r1621468987@nixpkgs.nixlore.dev>
In-Reply-To: <254668@nixpkgs.nixlore.dev>
References: <254668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254668#pullrequestreview-1621468987
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything looks good to me, I wonder what else upstream is using the steam directory for. If it's just to launch steam, perhaps we could submit a patch that allows them to get the steam executable from PATH instead of just looking in set places in the user's home folder?

Reviewed-by: huantianad <huantianad@users.noreply.github.com>
