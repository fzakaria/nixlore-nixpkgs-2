From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] whatsapp-for-linux: init at 1.1.5
Date: Fri, 02 Apr 2021 21:23:01 +0000
Message-ID: <117929.r627353361@nixpkgs.nixlore.dev>
In-Reply-To: <117929@nixpkgs.nixlore.dev>
References: <117929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117929#pullrequestreview-627353361
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Builds via ``nix-review`` on ``x86-64-linux``
* [ ] Not sure about backporting a package init to ``nixos-20.09``, that's a little unusual unless there's a specific reason (e.g. security update), especially when ``20.09`` is this late in its lifecycle. cc @doronbehar who approved the original init.
```
1 package built:
whatsapp-for-linux
```
