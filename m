From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/google-compute-config: fix module
Date: Wed, 01 Dec 2021 20:02:11 +0000
Message-ID: <144761.c984008692@nixpkgs.nixlore.dev>
In-Reply-To: <144761@nixpkgs.nixlore.dev>
References: <144761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144761#issuecomment-984008692
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a small question/suggestion related to this work:

On this line: https://github.com/NixOS/nixpkgs/blob/69e4bae195d12eb71ba971a787321f75ee7cac30/nixos/modules/virtualisation/google-compute-image.nix#L10 , shouldn't it be `google-compute-config.nix` instead of `google-compute-image.nix` ?

I'm new to Nix, so maybe I don't understand something :)
