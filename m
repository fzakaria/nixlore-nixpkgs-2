From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: a 'x86_64-darwin' with features {} is required to build '/nix/store/....-pandoc-2.14.0.2.drv', but I am a 'aarch64-darwin'
Date: Thu, 14 Oct 2021 12:45:28 +0000
Message-ID: <140816.c943321196@nixpkgs.nixlore.dev>
In-Reply-To: <140816@nixpkgs.nixlore.dev>
References: <140816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140816#issuecomment-943321196
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shaunsingh Can you reproduce this without having your dotfiles invovled?  It is entirely possible that your dot files are causing the problem, and this isn't a problem in Nixpkgs.
