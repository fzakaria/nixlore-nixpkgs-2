From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml: consistent minimum OCaml variable
Date: Tue, 16 Nov 2021 13:32:08 +0000
Message-ID: <144736.c970278488@nixpkgs.nixlore.dev>
In-Reply-To: <144736@nixpkgs.nixlore.dev>
References: <144736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144736#issuecomment-970278488
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are a few hints:

  - OCaml is spelt with a capital C;
  - minimal is an adjective, minimum is a name;
  - `pkgs/build-support/ocaml/default.nix` is quietly waiting to be retired from `nixpkgs`; why do you want to mess with it?
