From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan2: refactor
Date: Mon, 27 Jun 2022 11:17:15 +0000
Message-ID: <179301.c1167224833@nixpkgs.nixlore.dev>
In-Reply-To: <179301@nixpkgs.nixlore.dev>
References: <179301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179301#issuecomment-1167224833
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we use --with-os-features=getrandom,getentropy as suggested on botan.randombit.net/handbook/packaging.html?

Pretty please.

No strong opinions on setting distribution info. Wondering what to do about CA bundle path.
