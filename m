From: "thilobillerbeck" <thilobillerbeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Muse Sounds Manager
Date: Tue, 13 Feb 2024 23:14:35 +0000
Message-ID: <216432.c1942809581@nixpkgs.nixlore.dev>
In-Reply-To: <216432@nixpkgs.nixlore.dev>
References: <216432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216432#issuecomment-1942809581
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A solution I found to use an archived version of the app from arhive.org, this is kind of a hack but works for now.

I wrote a flake which packages Muse Sounds Manager based on the rpm package. You can find it here. Testing is greatly appreciated. If this turns out to work, I may also PR this into nixpkgs:

https://github.com/thilobillerbeck/muse-sounds-manager-nix
