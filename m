From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes on launch
Date: Sat, 05 Feb 2022 18:53:04 +0000
Message-ID: <157533.c1030679643@nixpkgs.nixlore.dev>
In-Reply-To: <157533@nixpkgs.nixlore.dev>
References: <157533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157533#issuecomment-1030679643
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would highly recommend adding it to configuration.nix. There's assumptions made by steam which can't be reflected by nixpkgs alone.
