From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: fix mishandling of empty package list
Date: Thu, 21 Apr 2022 19:37:25 +0000
Message-ID: <169316.c1105678676@nixpkgs.nixlore.dev>
In-Reply-To: <169316@nixpkgs.nixlore.dev>
References: <169316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169316#issuecomment-1105678676
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat related to this PR: I have begun writing a test for all this, but I want it to cover a bit more cases.

https://github.com/nagy/nixpkgs/blob/b7947a610c9d531665777c54f5ab9f3febffb4f1/nixos/tests/emacs-client.nix
