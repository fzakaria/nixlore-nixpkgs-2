From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Tue, 10 Jan 2023 22:41:10 +0000
Message-ID: <209063.c1377989886@nixpkgs.nixlore.dev>
In-Reply-To: <209063@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#issuecomment-1377989886
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Restores excessive rebuilds of `xz`, `texinfo` and friends to make main commit leaner. Will reintroduce it separately this evening.

Proposed 2 of 3 `perl` builds removal separately in https://github.com/NixOS/nixpkgs/pull/210118
