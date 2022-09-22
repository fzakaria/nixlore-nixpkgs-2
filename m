From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stylua: 0.14.3 -> 0.15.0
Date: Thu, 22 Sep 2022 01:03:38 +0000
Message-ID: <192279.c1254380673@nixpkgs.nixlore.dev>
In-Reply-To: <192279@nixpkgs.nixlore.dev>
References: <192279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192279#issuecomment-1254380673
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think all-features would have worked in this case so I just switched to `[ "lua54" "luau" ]`, also named it features instead of buildFeatures
