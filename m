From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Fri, 16 Oct 2020 15:24:26 +0000
Message-ID: <95542.c710113330@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#issuecomment-710113330
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronjanse That all sounds amazing, but to be fair is well beyond what merging this is blocked on. A simple "does it build" test, no qemu necessary, would suffice for now.

Of course it's great to do the qemu part too! (And I think @matthewbauer wrote some prior qemu tests that might be useful to ok at.) But I'm fine merging that in a follow-up PR.
