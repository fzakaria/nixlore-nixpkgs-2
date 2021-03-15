From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On aarch64-linux, any hackage package which isn't available on all platforms is unsupported
Date: Mon, 15 Mar 2021 11:05:04 +0000
Message-ID: <116095.c799329791@nixpkgs.nixlore.dev>
In-Reply-To: <116095@nixpkgs.nixlore.dev>
References: <116095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116095#issuecomment-799329791
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think this might be it https://hackage.haskell.org/package/distribution-nixpkgs-1.4.0/docs/src/Distribution.Nixpkgs.Meta.html#allKnownPlatforms, though it looks like adding aarch64 may need to be spun through elsewhere too. Will take a look later.
