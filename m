From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starship + undistract-me results in unusable shell
Date: Thu, 28 Sep 2023 01:15:10 +0000
Message-ID: <257720.c1738306046@nixpkgs.nixlore.dev>
In-Reply-To: <257720@nixpkgs.nixlore.dev>
References: <257720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257720#issuecomment-1738306046
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> starship seems to have some kind of undistract-me builtin

Is this the [Command Duration in the config](https://starship.rs/config/#command-duration)? I can't find any documentation about it actually doing desktop notifications. Starship by default does show command runtime in the next prompt though, which fulfils one of the two most important features.
