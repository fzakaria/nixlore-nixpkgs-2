From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bsdiff: security and bug fixes
Date: Sun, 14 Nov 2021 20:19:43 +0000
Message-ID: <145955.c968356865@nixpkgs.nixlore.dev>
In-Reply-To: <145955@nixpkgs.nixlore.dev>
References: <145955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145955#issuecomment-968356865
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, sorry, it seems like I've completely messed up the modified patch file so far. In the second commit, I forgot to add the patch file to the default.nix file, and in the second one, I pushed a faulty intermediate version of the patch. It should work now, sorry for the trouble
Result of `nixpkgs-review pr 145955` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- bsdiff
- globulation2
