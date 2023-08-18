From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: automatic initial setup and nixos tests
Date: Fri, 18 Aug 2023 12:26:54 +0000
Message-ID: <249211.c1683845214@nixpkgs.nixlore.dev>
In-Reply-To: <249211@nixpkgs.nixlore.dev>
References: <249211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249211#issuecomment-1683845214
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely not intended, i thought I guarded against that here

https://github.com/NixOS/nixpkgs/blob/8a294d53a8d940ccd4b8a567f8cbfb35827061bc/nixos/modules/services/databases/influxdb2.nix#L127

EDIT: Nevermind you meant the LoadCredentials
