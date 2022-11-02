From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Wed, 02 Nov 2022 19:05:37 +0000
Message-ID: <179406.c1301091083@nixpkgs.nixlore.dev>
In-Reply-To: <179406@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#issuecomment-1301091083
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hadn't actually noticed `Tirex` as a new failure, not sure why - hydra suggests it's been building ok for months https://hydra.nixos.org/eval/1784583?filter=tirex&compare=1784554&full=#tabs-still-succeed

Definitely recognize that `mapnik/box2d.hpp` error though. :confused:
