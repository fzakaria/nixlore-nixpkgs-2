From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.mkDerivation: make work in pkgsCross.ghcjs
Date: Thu, 05 Jan 2023 14:47:25 +0000
Message-ID: <209043.c1372312590@nixpkgs.nixlore.dev>
In-Reply-To: <209043@nixpkgs.nixlore.dev>
References: <209043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209043#issuecomment-1372312590
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it make sense to call the cross target also ghcjs? Won‘t that confuse people? Should we maybe call it "js" "javascript" or something?
