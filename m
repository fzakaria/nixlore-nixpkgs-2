From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: Allow read access to /etc
Date: Wed, 22 Dec 2021 03:24:36 +0000
Message-ID: <151642.c999256830@nixpkgs.nixlore.dev>
In-Reply-To: <151642@nixpkgs.nixlore.dev>
References: <151642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151642#issuecomment-999256830
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @nyanloutre it looks like upstream has a pretty good [service unit](https://github.com/navidrome/navidrome/blob/master/contrib/navidrome.service) available. Should we just use the upstream unit instead and push changes directly upstream through PRs to their codebase?
