From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wp4nix: init at 1.0.0
Date: Tue, 19 Apr 2022 00:10:33 +0000
Message-ID: <169183.c1101870860@nixpkgs.nixlore.dev>
In-Reply-To: <169183@nixpkgs.nixlore.dev>
References: <169183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169183#issuecomment-1101870860
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My 5 cents: If our wordpress support is mediocre and cannot be extended in a declarative fashion with themes/extensions, why are we keeping it in the first place? Then I'll assume that people are better off using a dumb container and Wordpress' auto update functionality.
