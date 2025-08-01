From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody module: add mod_pubsub
Date: Fri, 01 Aug 2025 09:58:22 +0000
Message-ID: <222916.c3143970342@nixpkgs.nixlore.dev>
In-Reply-To: <222916@nixpkgs.nixlore.dev>
References: <222916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222916#issuecomment-3143970342
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I would prefer someone take this over as a) I made this ages ago, forgetting most of the context & b) I switched to Ejabberd since the Prosody state in Nixpkgs became too stalemated on that rewrite that didn’t finish; this atrophy meant I was needing to turn *off* feature that were enabled by default just to try to get something running as well as redeclaration Lua warnings for the same reasons.
