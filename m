From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rust/lib: Add `toTargetVendor`
Date: Thu, 16 Feb 2023 03:54:34 +0000
Message-ID: <216555.c1432471543@nixpkgs.nixlore.dev>
In-Reply-To: <216555@nixpkgs.nixlore.dev>
References: <216555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216555#issuecomment-1432471543
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Implementation LGTM, but could you (maybe) add a description/motivation to the commit message? (Like, explain why this would be useful?)

I added a comment. Going to be used in crate2nix for correctly determining the vendor for dependency resolution.
