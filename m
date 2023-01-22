From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: refactor
Date: Sun, 22 Jan 2023 14:15:51 +0000
Message-ID: <211867.c1399500552@nixpkgs.nixlore.dev>
In-Reply-To: <211867@nixpkgs.nixlore.dev>
References: <211867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211867#issuecomment-1399500552
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix run "github:NixOS/nixpkgs?ref=pull/211867/head#scilab-bin"` if you are using flake.

Should I set `mainProgram` to `scilab`? I don't think `scilab-bin` is directly callable.
