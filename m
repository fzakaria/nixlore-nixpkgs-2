From: "viniciusmuller" <viniciusmuller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.fzf-vim is broken
Date: Tue, 14 Sep 2021 09:27:21 +0000
Message-ID: <137652.c918978336@nixpkgs.nixlore.dev>
In-Reply-To: <137652@nixpkgs.nixlore.dev>
References: <137652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137652#issuecomment-918978336
X-GitHub-Login: viniciusmuller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, updating nixpkgs worked. I was updating the flake nixpkgs but home-manager was using a different nixpkgs, now it works atleast with upstream nixpkgs. Shall I close?
