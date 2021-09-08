From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirakurun: build with yarn2nix
Date: Wed, 08 Sep 2021 01:14:50 +0000
Message-ID: <136794.c914763887@nixpkgs.nixlore.dev>
In-Reply-To: <136794@nixpkgs.nixlore.dev>
References: <136794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136794#issuecomment-914763887
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NPM package in question isn't a direct dependency of Mirakurun, so it's not possible to remove it by modifying `package.json`.
