From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lscolors: 0.7.1 -> 0.8.0
Date: Sun, 03 Oct 2021 14:45:54 +0000
Message-ID: <140379.c932966003@nixpkgs.nixlore.dev>
In-Reply-To: <140379@nixpkgs.nixlore.dev>
References: <140379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140379#issuecomment-932966003
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[the crates.io version includes a Cargo.lock](https://docs.rs/crate/lscolors/0.8.0/source/Cargo.lock)
replacing `fetchFromGitHub` with `fetchCrate` should be fine here
