From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coder: init at 0.12.4
Date: Sat, 12 Nov 2022 05:34:02 +0000
Message-ID: <200070.c1312373745@nixpkgs.nixlore.dev>
In-Reply-To: <200070@nixpkgs.nixlore.dev>
References: <200070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200070#issuecomment-1312373745
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this package does not work as expected as it does not include the web UI (Try running `coder server` and visiting the url provided). 

There is a much more detailed PR open currently, which also includes a nixos module - https://github.com/NixOS/nixpkgs/pull/197613
