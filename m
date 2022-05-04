From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix sile for darwin platforms now that there is a makeBinaryWrapper solution
Date: Wed, 04 May 2022 11:35:02 +0000
Message-ID: <171473.c1117206435@nixpkgs.nixlore.dev>
In-Reply-To: <171473@nixpkgs.nixlore.dev>
References: <171473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171473#issuecomment-1117206435
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice if we could get sile deployable on darwin again using that solution.

cc @teto as the Lua eco system maintainer. Do you think we can make all Lua environment wrappers use `makeBinaryWrapper`?
