From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrbk: Fix shebangs
Date: Tue, 08 Sep 2020 21:40:38 +0000
Message-ID: <97465.r484510483@nixpkgs.nixlore.dev>
In-Reply-To: <97465@nixpkgs.nixlore.dev>
References: <97465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97465#pullrequestreview-484510483
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [x] Diff mostly LGTM
* [x] Commits LGTM
* [x] Add meta.changelog
* [x] Update license to ``gpl3Only`` https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206
* [x] Remove atypical/(?useless?) ``inherit version`` in ``meta``
* [x] Builds cleanly via ``nix-review``:

```
https://github.com/NixOS/nixpkgs/pull/97465
1 package built:
btrbk
```
