From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.black: 19.10b0 -> 20.8b1
Date: Thu, 24 Sep 2020 15:32:43 +0000
Message-ID: <96456.c698420716@nixpkgs.nixlore.dev>
In-Reply-To: <96456@nixpkgs.nixlore.dev>
References: <96456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96456#issuecomment-698420716
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shall I do something about the errors that occured while running `nix-review`? And if yes, what can I do about it?

If the failures are broken on ``master`` branch, then you don't need to do anything. If they are broken with this upgrade, then we need to figure out how to fix them.
