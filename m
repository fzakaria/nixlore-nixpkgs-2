From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mirage: 0.6.4 -> 0.7.0
Date: Sat, 20 Mar 2021 18:09:40 +0000
Message-ID: <115189.c803436933@nixpkgs.nixlore.dev>
In-Reply-To: <115189@nixpkgs.nixlore.dev>
References: <115189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189#issuecomment-803436933
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks pantalaimon. I provide a fix in https://github.com/NixOS/nixpkgs/commit/ee15c78aeffb5cc8e5713f5bfd0da35357b04bd6
wrt enabling test for matrix-nio as suggested by @risicle here is a fix: https://github.com/NixOS/nixpkgs/commit/c48af032715751ed4fb3019a299e7f61d2d75ca4

It seems you haven't ticked the box allowing me to push these directly to your PR so you'll have to pick these commits by hand.
