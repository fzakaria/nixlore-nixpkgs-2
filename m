From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: add extraConfig option
Date: Tue, 07 Jul 2026 20:33:37 +0000
Message-ID: <254060.c4908431532@nixpkgs.nixlore.dev>
In-Reply-To: <254060@nixpkgs.nixlore.dev>
References: <254060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254060#issuecomment-4908431532
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would probably be doable, but geoclue does have some conditional settings and it seems like there are a bunch of `appConfig` uses throughout nixpkgs. given that i'm not really using geoclue anymore i don't feel like i could actually reasonably test those changes, sorry
