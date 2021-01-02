From: "fishy" <fishy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_2-dev: init at dev.go2go branch
Date: Sat, 02 Jan 2021 18:39:57 +0000
Message-ID: <107538.c753513817@nixpkgs.nixlore.dev>
In-Reply-To: <107538@nixpkgs.nixlore.dev>
References: <107538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107538#issuecomment-753513817
X-GitHub-Login: fishy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the merge of this (or at least I believe so, I'm new to nixpkgs), my `go-1.15.6` auto upgraded to `go-2` with `nix-channel --update && nix-env -u`.

Should we rename this one as something like `go2-2` to avoid that? Or what's the correct way to "pin" my go at `1.*`, but still keep updated?
