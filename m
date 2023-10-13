From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When updating `nixpkgs-check-by-name`, it should be run on Nixpkgs
Date: Fri, 13 Oct 2023 01:03:37 +0000
Message-ID: <256789.c1760611903@nixpkgs.nixlore.dev>
In-Reply-To: <256789@nixpkgs.nixlore.dev>
References: <256789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256789#issuecomment-1760611903
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this should be done after all. With the latest idea [here](https://github.com/NixOS/nixpkgs/issues/256788#issuecomment-1760610982), the latest version of the tooling in Nixpkgs needs to stay independent of the pinned version used for CI.
