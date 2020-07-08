From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnupg: unable to locate a valid pinentry command
Date: Wed, 08 Jul 2020 20:54:48 +0000
Message-ID: <92084.c655751911@nixpkgs.nixlore.dev>
In-Reply-To: <92084@nixpkgs.nixlore.dev>
References: <92084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92084#issuecomment-655751911
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer do you use home-manager or not? Is this a graphical or non-graphical system? Can you show us the output of `systemctl --user cat gpg-agent.service`?
