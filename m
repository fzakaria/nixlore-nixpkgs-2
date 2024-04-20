From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm will fail if last ran `setupCommands` command exits with failure status code
Date: Sat, 20 Apr 2024 23:03:28 +0000
Message-ID: <214845.c2067809286@nixpkgs.nixlore.dev>
In-Reply-To: <214845@nixpkgs.nixlore.dev>
References: <214845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214845#issuecomment-2067809286
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've not checked if this is still an issue, but I guess either it's not, or no one noticed the root cause of their issues is this.

I will not attempt to fix this, as I've moved away from lightdm anyway.
