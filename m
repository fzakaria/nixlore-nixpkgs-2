From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl: 2.2.9 -> 2.2.10
Date: Sun, 13 Nov 2022 17:30:09 +0000
Message-ID: <200994.c1312781846@nixpkgs.nixlore.dev>
In-Reply-To: <200994@nixpkgs.nixlore.dev>
References: <200994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200994#issuecomment-1312781846
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting; same as borg. What arch are you? I assume Linux? On darwin x86-64 it seems to work without changes, both using your nix-shell invocation, or doing nix-build -A sbcl from my local checkout. I can run and use sbcl 2.2.10.

Since I also don't know what this means, I'll have to spin up a vm somewhere and investigate.
