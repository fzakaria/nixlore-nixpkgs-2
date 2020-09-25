From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improved module errors
Date: Fri, 25 Sep 2020 15:03:01 +0000
Message-ID: <98155.c698981294@nixpkgs.nixlore.dev>
In-Reply-To: <98155@nixpkgs.nixlore.dev>
References: <98155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98155#issuecomment-698981294
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR improves `toPretty` for it to be possible to render only the first couple lines, without evaluating the whole thing: https://github.com/NixOS/nixpkgs/pull/98761
