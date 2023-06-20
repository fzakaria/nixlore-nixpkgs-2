From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cargo vendor for two crates from different commit of a workspace
Date: Tue, 20 Jun 2023 17:30:28 +0000
Message-ID: <238417.c1599224089@nixpkgs.nixlore.dev>
In-Reply-To: <238417@nixpkgs.nixlore.dev>
References: <238417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238417#issuecomment-1599224089
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@figsoda How did you reproduce this problem without nix? I cloned the repo locally and run `cargo vendor` and `cargo build --offline`. It works.
