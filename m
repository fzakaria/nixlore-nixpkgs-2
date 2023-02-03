From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.findlib: explain how to bypass the dep conflict detection
Date: Fri, 03 Feb 2023 19:58:47 +0000
Message-ID: <214239.c1416339609@nixpkgs.nixlore.dev>
In-Reply-To: <214239@nixpkgs.nixlore.dev>
References: <214239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214239#issuecomment-1416339609
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's already there, as the last paragraph of https://nixos.org/manual/nixpkgs/unstable/#sec-language-ocaml-user-guide

I thought as you were impacted and yet did not find the info, it would be good to put it in the error message.

About rebuild count, should I target staging instead?
