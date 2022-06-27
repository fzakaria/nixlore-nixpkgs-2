From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Mon, 27 Jun 2022 12:58:47 +0000
Message-ID: <153665.c1167321416@nixpkgs.nixlore.dev>
In-Reply-To: <153665@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#issuecomment-1167321416
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created a PR: https://github.com/paulsmith/nixpkgs/pull/1 which
 - incorporated @wegank 's changes from https://github.com/wegank/nixos-config/tree/main/hardware/parallels-unfree
 - fixed a few remaining issues that @Strum355 mentored
 - updated parallels tools to the last version 17.1.4 (51567)

I just tested it on Version 17.1.4 (51567) with on Intel mac and it works fine with OpenGL (see screenshot).

Can it be merged? I feel that it makes life of a lot of people much easy.

https://user-images.githubusercontent.com/37775/175924398-c050a9cd-ab93-4ba4-a48c-9d365830a925.png
