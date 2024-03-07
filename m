From: "rupurt" <rupurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tree-sitter fails to build with webUISupport set to true
Date: Thu, 07 Mar 2024 18:50:15 +0000
Message-ID: <241304.c1984211252@nixpkgs.nixlore.dev>
In-Reply-To: <241304@nixpkgs.nixlore.dev>
References: <241304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241304#issuecomment-1984211252
X-GitHub-Login: rupurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ErinvanderVeen I still get this error with tree-sitter 0.20.9 in a Nix flake. Did setting the emcc cache outside the nix store fix the build for you?
