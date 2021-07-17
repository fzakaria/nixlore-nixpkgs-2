From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zeronet does not start
Date: Sat, 17 Jul 2021 17:11:51 +0000
Message-ID: <130466.c881929026@nixpkgs.nixlore.dev>
In-Reply-To: <130466@nixpkgs.nixlore.dev>
References: <130466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130466#issuecomment-881929026
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's weird that there is a broken application launder though. I think we should just remove it (edit: I just checked and there isn't any?!?). Patching the default directory is also an option, but I'm a bit against it especially since we have a working NixOS module. What do you think, @N0lim ?
