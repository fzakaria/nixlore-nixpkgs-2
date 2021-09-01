From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.baobab: use strictDeps
Date: Wed, 01 Sep 2021 12:54:13 +0000
Message-ID: <136058.c910255321@nixpkgs.nixlore.dev>
In-Reply-To: <136058@nixpkgs.nixlore.dev>
References: <136058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136058#issuecomment-910255321
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to partially revert this in 6cc260cfd60, since it broke the wrapper. Sorry, should have realized that sooner.
