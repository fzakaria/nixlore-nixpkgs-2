From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.72.0 -> 2.72.1
Date: Wed, 20 Apr 2022 05:38:08 +0000
Message-ID: <168747.c1103490961@nixpkgs.nixlore.dev>
In-Reply-To: <168747@nixpkgs.nixlore.dev>
References: <168747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168747#issuecomment-1103490961
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built `glib` `gtk3` on {x86_64,aarch64}-{linux,darwin} using ofborg (with merge base `master`) :sweat_drops: 

> Looks like it fails on [aarch64-darwin](https://logs.nix.ci/?attempt_id=6d86562b-2f8e-4abc-9272-06361aa48f3b&key=nixos%2Fnixpkgs.168747).

Maybe not related to this update? https://github.com/NixOS/nixpkgs/pull/160343#issuecomment-1072927930
