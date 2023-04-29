From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.style-dictionary: init at v3.7.2
Date: Sat, 29 Apr 2023 04:16:57 +0000
Message-ID: <219834.c1528645960@nixpkgs.nixlore.dev>
In-Reply-To: <219834@nixpkgs.nixlore.dev>
References: <219834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219834#issuecomment-1528645960
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you please rewrite it to derivation using `buildNpmPackage` to avoid updating `node-packages` as much as possible?
