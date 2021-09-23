From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] roc-toolkit: init at master
Date: Thu, 23 Sep 2021 09:53:02 +0000
Message-ID: <139054.c925664139@nixpkgs.nixlore.dev>
In-Reply-To: <139054@nixpkgs.nixlore.dev>
References: <139054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139054#issuecomment-925664139
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found a working derivation with the dependencies (including openfec) and pulseaudio modules:
https://github.com/vkleen/machines/blob/c3ca8298c6807b81565c4ca12f5f631616272edb/pkgs/applications/audio/misc/roc-toolkit/default.nix

Perhaps you can use something from that and credit the author or maybe the author is willing to contribute themselves ;)

/cc @vkleen
