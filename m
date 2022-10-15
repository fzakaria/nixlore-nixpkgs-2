From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish: unmark as broken on darwin
Date: Sat, 15 Oct 2022 18:41:17 +0000
Message-ID: <195811.c1279805374@nixpkgs.nixlore.dev>
In-Reply-To: <195811@nixpkgs.nixlore.dev>
References: <195811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195811#issuecomment-1279805374
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This made me test if it works if we simply provide it `libunwind`, and it does for me, macos 10.15.
