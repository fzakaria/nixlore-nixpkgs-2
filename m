From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: Patch op-ssh-sign to work
Date: Mon, 03 Oct 2022 17:14:43 +0000
Message-ID: <193454.c1265770935@nixpkgs.nixlore.dev>
In-Reply-To: <193454@nixpkgs.nixlore.dev>
References: <193454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193454#issuecomment-1265770935
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll hit merge. 1p could use a few more fixups (deduping, adding the shared electron arguments, and wrapping the other helper that's distributed with it, whatever it's supposed to do), but I don't have the time to do it all myself right now.

Thanks for fixing up the commit signing integration.
