From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: mesa on darwin
Date: Mon, 29 May 2023 12:33:23 +0000
Message-ID: <233265.c1567083123@nixpkgs.nixlore.dev>
In-Reply-To: <233265@nixpkgs.nixlore.dev>
References: <233265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233265#issuecomment-1567083123
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw this come up in the Mesa discussion. I’d like to look at it (though I don’t think Mesa should be built on Darwin, so I’d be looking at how to remove it as a dependency where possible), but I’m currently focused on the LLVM update for the Darwin stdenv (now tracked at #234710).
