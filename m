From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Fri, 03 Feb 2023 10:16:59 +0000
Message-ID: <194345.c1415608671@nixpkgs.nixlore.dev>
In-Reply-To: <194345@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#issuecomment-1415608671
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Also https://github.com/NixOS/nix/pull/7087 was merged this week. Would you be interested in trying it out and updating this PR to set the right flag?

`nix shell nix` will make you a nix that supports it, although you do have to set an experimental feature for now.
