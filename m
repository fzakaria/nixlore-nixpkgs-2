From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python38Packages.meson
Date: Sun, 05 Mar 2023 17:03:28 +0000
Message-ID: <218108.c1455146680@nixpkgs.nixlore.dev>
In-Reply-To: <218108@nixpkgs.nixlore.dev>
References: <218108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218108#issuecomment-1455146680
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `katawa-shoujo` -> `unrpa` (extracting icon for desktop file) -> `uncompyle6` requires python38:

uncompyle6 is an optional dependency, it should work fine without.
