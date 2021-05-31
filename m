From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wio: Build with wlroots 0.13
Date: Mon, 31 May 2021 20:56:40 +0000
Message-ID: <123014.c851679569@nixpkgs.nixlore.dev>
In-Reply-To: <123014@nixpkgs.nixlore.dev>
References: <123014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123014#issuecomment-851679569
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres FYI: I eventually posted to the ML and Drew replied that the status of wio is: "Abandoned, you should fork it." ([source](https://lists.sr.ht/~sircmpwn/wio/%3CYLEcGabBxsoopxgY%40jarvis.primeos.dev%3E#%3CCBP0Z8B62KV8.2MPY6PPGZTG9M@taiga%3E=)).

wio will likely require changes again once wlroots 0.14 gets released so we might want to eventually drop this Nixpkgs package, at least if no one wants to actively maintain a proper fork.
