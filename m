From: "TristanCacqueray" <TristanCacqueray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.ghc96: bump memory and parallel
Date: Mon, 27 Mar 2023 16:51:41 +0000
Message-ID: <223284.c1485488022@nixpkgs.nixlore.dev>
In-Reply-To: <223284@nixpkgs.nixlore.dev>
References: <223284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223284#issuecomment-1485488022
X-GitHub-Login: TristanCacqueray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn yeah, I was wondering why changing any attributes always resulted in the same patch, until I saw difftastic example and added a name :)

@sternenseemann that looks much better, thanks! I squashed the update onto the existing commit, I hope that's ok.
