From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: update llvm on darwin to current
Date: Fri, 19 Mar 2021 02:08:37 +0000
Message-ID: <116700.c802465259@nixpkgs.nixlore.dev>
In-Reply-To: <116700@nixpkgs.nixlore.dev>
References: <116700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116700#issuecomment-802465259
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thefloweringash it doesn't seem to happen to me on either `aarch64-darwin` or `x86_64-darwin` (`master` branch there). How can I replicate this?

Seems to be a problem with staging, so either building that, or this current HEAD of this PR should show it.
