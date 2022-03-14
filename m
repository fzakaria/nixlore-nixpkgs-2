From: "kastaren" <kastaren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Mon, 14 Mar 2022 22:19:45 +0000
Message-ID: <152113.c1067358833@nixpkgs.nixlore.dev>
In-Reply-To: <152113@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#issuecomment-1067358833
X-GitHub-Login: kastaren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as under Arch this seems to work fine for me running ROCm 5.0 on my AMD Radeon VII (gfx906). I haven't tested it extensively under nix yet but it works and performance is fine under Arch with the same ROCm setup. I have noticed in the past mostly running the pro drivers that it can take a little time before you get image after installing a new version of Resolve, but after that things runs smoothly for me.
