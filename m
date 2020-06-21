From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustracer: fails on nixos-unstable
Date: Sun, 21 Jun 2020 20:02:42 +0000
Message-ID: <89481.c647174846@nixpkgs.nixlore.dev>
In-Reply-To: <89481@nixpkgs.nixlore.dev>
References: <89481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89481#issuecomment-647174846
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be possible to add another channel for stbale (e.g. `nixpkgs-stable`) and then do `import <nixpkgs-stable>`. But I may be wrong, I don't use `nix-channel` on my systems.
