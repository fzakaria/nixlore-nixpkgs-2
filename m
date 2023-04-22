From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.text-time: remove broken attribute
Date: Sat, 22 Apr 2023 14:35:05 +0000
Message-ID: <227620.c1518674058@nixpkgs.nixlore.dev>
In-Reply-To: <227620@nixpkgs.nixlore.dev>
References: <227620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227620#issuecomment-1518674058
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But the package set we curate is for ghc 9.2. We should either make sure the package builds on ghc 9.2, or we only mark it as unbroken on 9.6.
