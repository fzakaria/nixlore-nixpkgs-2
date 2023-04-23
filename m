From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rye: init at unstable-2023-04-23
Date: Sun, 23 Apr 2023 17:01:05 +0000
Message-ID: <227834.c1519111033@nixpkgs.nixlore.dev>
In-Reply-To: <227834@nixpkgs.nixlore.dev>
References: <227834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227834#issuecomment-1519111033
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No need for `Security` ?

It's propagated, see `pkgs/os-specific/darwin/apple-sdk/frameworks.nix` and `pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix`.
