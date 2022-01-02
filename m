From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: update providers
Date: Sun, 02 Jan 2022 13:20:01 +0000
Message-ID: <153201.c1003715073@nixpkgs.nixlore.dev>
In-Reply-To: <153201@nixpkgs.nixlore.dev>
References: <153201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153201#issuecomment-1003715073
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After this PR is merged, `["cloudstack", "segment", "vthunder"]` are the only providers that don't have a `provider-source-address`. I propose that those get removed so we can remove the old support.

I've got a PR for those: https://github.com/NixOS/nixpkgs/pull/153206
