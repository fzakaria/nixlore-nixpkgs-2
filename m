From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrgb: init module
Date: Thu, 30 Dec 2021 20:21:20 +0000
Message-ID: <152791.c1003169850@nixpkgs.nixlore.dev>
In-Reply-To: <152791@nixpkgs.nixlore.dev>
References: <152791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152791#issuecomment-1003169850
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @mweinelt 

I tried to apply https://github.com/NixOS/nixpkgs/pull/125413#discussion_r644489365 , but always got a failure message, even when adding all `hidraw`, `usb`, and `i2c` devices.

I think this is still a vast improvement over what we have now (which is nothing).
