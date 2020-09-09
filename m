From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: allow loading external extensions
Date: Wed, 09 Sep 2020 15:29:11 +0000
Message-ID: <95114.c689638624@nixpkgs.nixlore.dev>
In-Reply-To: <95114@nixpkgs.nixlore.dev>
References: <95114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95114#issuecomment-689638624
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, could you not have used symlinkJoin from pkgs/build-support/trivial-builders.nix instead of writing your own linking loop?

Yes, very nice simplification - done, thanks!
