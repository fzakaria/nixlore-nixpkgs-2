From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.pyqtgraph 0.13.3
Date: Mon, 18 Sep 2023 08:19:00 +0000
Message-ID: <255825.c1722949427@nixpkgs.nixlore.dev>
In-Reply-To: <255825@nixpkgs.nixlore.dev>
References: <255825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255825#issuecomment-1722949427
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wish there were a better way to do this, but we may need to patch pyopengl like https://github.com/NixOS/nixpkgs/pull/202434
