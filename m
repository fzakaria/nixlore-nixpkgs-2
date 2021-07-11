From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: update bootstrap tools for x86_64-darwin
Date: Sun, 11 Jul 2021 14:39:07 +0000
Message-ID: <129854.c877810877@nixpkgs.nixlore.dev>
In-Reply-To: <129854@nixpkgs.nixlore.dev>
References: <129854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129854#issuecomment-877810877
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I pushed the set of all planned changes to a temporary branch, and (temporarily) modified the usual jobset to read from there, giving https://hydra.nixos.org/eval/1685435

EDIT: for reference, [stdenv](https://hydra.nixos.org/build/147619736) built fine.
