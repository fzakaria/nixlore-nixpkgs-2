From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: Init module Waydroid
Date: Sat, 16 Oct 2021 15:52:35 +0000
Message-ID: <141076.c944939128@nixpkgs.nixlore.dev>
In-Reply-To: <141076@nixpkgs.nixlore.dev>
References: <141076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141076#issuecomment-944939128
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! I don't know much about systemd, but I'd think you want to tighten the unit up a little bit with some sandboxing/security features? There should be examples in other modules, I think.

Never got around to changing my kernel to the _right_ kernel for testing waydroid out.
