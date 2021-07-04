From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cataclysm-dda: 0.E-3 -> 0.F, cataclysm-dda-git: 2020-12-09 -> 2021-07-03
Date: Sun, 04 Jul 2021 04:56:17 +0000
Message-ID: <129150.c873521915@nixpkgs.nixlore.dev>
In-Reply-To: <129150@nixpkgs.nixlore.dev>
References: <129150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129150#issuecomment-873521915
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `OSX_MIN=10.4` to make flag works fine for me on darwin. ~~Alternatively use `darwin.apple_sdk_11_0` instead?~~ `darwin.apple_sdk_11_0` is still not available for my Intel Mac for some reason.
