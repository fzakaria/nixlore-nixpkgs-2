From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-shell: 3.36.4 -> 3.36.5
Date: Thu, 20 Aug 2020 20:44:42 +0000
Message-ID: <95694.c677894421@nixpkgs.nixlore.dev>
In-Reply-To: <95694@nixpkgs.nixlore.dev>
References: <95694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95694#issuecomment-677894421
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasj19 I'm noticing alot of your commit messages are missing the `gnome3` attribute. I believe for package updates it's important that the attribute is always buildable. I do understand it's a bit confusing since we haven't moved all of gnome to toplevel yet :grin:
