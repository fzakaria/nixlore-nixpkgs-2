From: "svmhdvn" <svmhdvn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc810x: remove obsolete overrides (1/x)
Date: Thu, 02 Jul 2020 15:38:11 +0000
Message-ID: <91945.c653079295@nixpkgs.nixlore.dev>
In-Reply-To: <91945@nixpkgs.nixlore.dev>
References: <91945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91945#issuecomment-653079295
X-GitHub-Login: svmhdvn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the catch, I'll leave `doJailbreak` on.

@GrahamcOfBorg build haskell.packages.ghc8101.async
@GrahamcOfBorg build haskell.packages.ghc8101.ChasingBottoms
@GrahamcOfBorg build haskell.packages.ghc8101.ed25519
@GrahamcOfBorg build haskell.packages.ghc8101.email-validate
