From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `reanimate-svg` Haskell package is broken due to failing tests
Date: Mon, 03 Jan 2022 08:20:17 +0000
Message-ID: <153078.c1003931215@nixpkgs.nixlore.dev>
In-Reply-To: <153078@nixpkgs.nixlore.dev>
References: <153078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153078#issuecomment-1003931215
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Haskell maintainers here in Nixpkgs would definitely appreciate if someone could look into this and try to figure out if this is an actual error that needs to be reported upstream, or if this is just a quirk of the Nix Haskell builder environment (in which case, the tests should just be disabled).
