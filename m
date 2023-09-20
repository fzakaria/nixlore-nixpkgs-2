From: "squell" <squell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo-rs tracking issue
Date: Wed, 20 Sep 2023 08:17:41 +0000
Message-ID: <253465.c1727206866@nixpkgs.nixlore.dev>
In-Reply-To: <253465@nixpkgs.nixlore.dev>
References: <253465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253465#issuecomment-1727206866
X-GitHub-Login: squell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [skip self check when run as root](https://github.com/NixOS/nixpkgs/blob/9b7c14b3504abe9d2201f5a8dd5774be2aaefb4e/pkgs/tools/security/sudo-rs/default.nix#L28) has been adopted by the sudo-rs team: https://github.com/memorysafety/sudo-rs/pull/772.
