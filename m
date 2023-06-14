From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] npm-check: init at 6.0.1
Date: Wed, 14 Jun 2023 17:02:26 +0000
Message-ID: <237510.c1591664696@nixpkgs.nixlore.dev>
In-Reply-To: <237510@nixpkgs.nixlore.dev>
References: <237510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237510#issuecomment-1591664696
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you please add it using buildNpmPackage?
We don't want to add new packages to node-packages as much as possible.

see, https://github.com/NixOS/nixpkgs/issues/229475
