From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: with stdenv.lib; in meta -> with lib;
Date: Mon, 11 Jan 2021 06:13:21 +0000
Message-ID: <108978.c757646049@nixpkgs.nixlore.dev>
In-Reply-To: <108978@nixpkgs.nixlore.dev>
References: <108978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108978#issuecomment-757646049
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Jan 10, 2021 at 01:43:49PM -0800, deliciouslytyped wrote:
> Couldn't you test it by generating all the drvs and making sure they're invariant?

OfBorg does that. ;)

I've been approving all the PRs for this so far provisionally, on the
condition that OfBorg finds them to be rebuild-0.
