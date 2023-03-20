From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subsurface: add dependencies for transports
Date: Mon, 20 Mar 2023 03:00:54 +0000
Message-ID: <222037.c1475539054@nixpkgs.nixlore.dev>
In-Reply-To: <222037@nixpkgs.nixlore.dev>
References: <222037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222037#issuecomment-1475539054
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately my laptop is too old to test the bluetooth side of things.

Bluetooth has worked for me in the past with my Shearwater Petrel. 
It's probably been propagated by some other package and ends up working that way, either way it doesn't hurt to be explicit about adding it to the build.
