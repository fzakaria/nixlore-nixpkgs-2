From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add ldflag for treesitter plugins requiring libstdc++
Date: Tue, 25 Jan 2022 16:27:12 +0000
Message-ID: <155688.c1021371765@nixpkgs.nixlore.dev>
In-Reply-To: <155688@nixpkgs.nixlore.dev>
References: <155688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155688#issuecomment-1021371765
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that this broke at least darwin/arm64, just tested locally and am having the same build errors as hydra link
