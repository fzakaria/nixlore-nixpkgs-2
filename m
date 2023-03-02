From: "inscapist" <inscapist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv doesn't work with local "unbuilt" gems ("path" source)
Date: Thu, 02 Mar 2023 01:32:02 +0000
Message-ID: <197556.c1451142422@nixpkgs.nixlore.dev>
In-Reply-To: <197556@nixpkgs.nixlore.dev>
References: <197556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197556#issuecomment-1451142422
X-GitHub-Login: inscapist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[ruby-nix](https://github.com/sagittaros/ruby-nix) is simply a modified `bundlerEnv`, exposed as flake. It is designed for ruby development.

@zarelit  can you clarify what you meant by packaging? Are you writing a public gem?
