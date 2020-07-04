From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] GHC / Haskell packages, wasm cross compilation support
Date: Sat, 04 Jul 2020 15:17:50 +0000
Message-ID: <92168.r442614430@nixpkgs.nixlore.dev>
In-Reply-To: <92168@nixpkgs.nixlore.dev>
References: <92168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92168#pullrequestreview-442614430
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though WebGHC doesn't support the older GHCs, could we apply these changes to them too? Should be harmless and helps avoid them accidentally drifting out of sync. (And keeps alive the hope that somebody will finally write an abstraction to replace the copy-paste.)
