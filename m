From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: optionally build the Python module
Date: Tue, 15 Mar 2022 17:46:33 +0000
Message-ID: <153476.c1068274439@nixpkgs.nixlore.dev>
In-Reply-To: <153476@nixpkgs.nixlore.dev>
References: <153476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153476#issuecomment-1068274439
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I'd keep the arg name `python` and specify it as `python3` in `all-packages.nix`
