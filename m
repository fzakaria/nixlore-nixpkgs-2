From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.black: raise ulimit during checkPhase
Date: Sat, 12 Nov 2022 09:41:04 +0000
Message-ID: <200742.c1312426673@nixpkgs.nixlore.dev>
In-Reply-To: <200742@nixpkgs.nixlore.dev>
References: <200742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200742#issuecomment-1312426673
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused. Isn't the linked [hydra failure](https://hydra.nixos.org/build/198288210) on x86_64-linux but the change in this PR would only apply on darwin?
