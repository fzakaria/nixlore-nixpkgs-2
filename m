From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powertop-unstable: init at 2023-04-03
Date: Thu, 06 Apr 2023 04:12:50 +0000
Message-ID: <223822.c1498466428@nixpkgs.nixlore.dev>
In-Reply-To: <223822@nixpkgs.nixlore.dev>
References: <223822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223822#issuecomment-1498466428
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> powertop is already in nixpkgs, there is no necessary add powertop-unstable, if you want to use the latest commit, you should override it by yourself.

I don't have strong feelings in this regard, [there are a number of other packages](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=-unstable) that have `unstable` variants so it didn't seem too unusual to propose. If you're firmly against though then I'm happy to close.
