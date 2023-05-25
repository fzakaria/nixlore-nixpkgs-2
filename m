From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeScriptBin, writeShellScriptBin: add meta.mainProgram automatically
Date: Thu, 25 May 2023 21:24:11 +0000
Message-ID: <234072.c1563523568@nixpkgs.nixlore.dev>
In-Reply-To: <234072@nixpkgs.nixlore.dev>
References: <234072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234072#issuecomment-1563523568
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@figsoda Some utilities such as [NixOS/bundlers](https://github.com/NixOS/bundlers/blob/master/flake.nix#L26) would try look for `meta.mainProgram`.
