From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Thu, 29 Sep 2022 21:18:38 +0000
Message-ID: <192671.c1262825714@nixpkgs.nixlore.dev>
In-Reply-To: <192671@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#issuecomment-1262825714
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You probably need something like this patch for doas

Yep, that did the trick. All seems to be working locally for me now. Tests also pass (let's wait for ofborg just to double check).
