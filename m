From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.3.5 -> 0.3.8
Date: Mon, 13 Sep 2021 04:35:17 +0000
Message-ID: <137576.r752303946@nixpkgs.nixlore.dev>
In-Reply-To: <137576@nixpkgs.nixlore.dev>
References: <137576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137576#pullrequestreview-752303946
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

#### The app no longer runs with this upgrade, please don't merge this.

```
/nix/store/wplafnwam87nmyxgkgqbdz80cchwgbdw-electron-14.0.0/lib/electron/.electron-wrapped /nix/store/xhn2abg7kgch8w6rlp76dwwldnnacp4n-logseq-0.3.8/share/logseq/resources/app: symbol lookup error: /nix/store/xhn2abg7kgch8w6rlp76dwwldnnacp4n-logseq-0.3.8/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node: undefined symbol: _ZN2v816FunctionTemplate3NewEPNS_7IsolateEPFvRKNS_20FunctionCallbackInfoINS_5ValueEEEENS_5LocalIS4_EENSA_INS_9SignatureEEEiNS_19ConstructorBehaviorENS_14SideEffectTypeEPKNS_9CFunctionE
```
