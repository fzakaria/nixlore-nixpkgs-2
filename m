From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: remove fallocate and use dd as the main swap creation method
Date: Sun, 14 Nov 2021 12:13:21 +0000
Message-ID: <145758.c968279202@nixpkgs.nixlore.dev>
In-Reply-To: <145758@nixpkgs.nixlore.dev>
References: <145758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145758#issuecomment-968279202
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't the current logic already allow for resizing existing swap files? (with regards to the fixme comment)

Yes but the fixme hadn't been removed
