From: "toothbrush" <toothbrush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] asdf-vm: init at 0.7.8, fn-cli: init at 0.5.99
Date: Thu, 10 Sep 2020 01:45:24 +0000
Message-ID: <92924.c689921434@nixpkgs.nixlore.dev>
In-Reply-To: <92924@nixpkgs.nixlore.dev>
References: <92924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92924#issuecomment-689921434
X-GitHub-Login: toothbrush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an update, installing `binutils` got me further with `asdf install python 3.8.1`, but next `pip` failed next saying it needs `zlib`.  I wonder what would be the "Nix"y way of managing these dependencies?
