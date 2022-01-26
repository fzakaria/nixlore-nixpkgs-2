From: "csabahenk" <csabahenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby: documentation is missing
Date: Wed, 26 Jan 2022 13:29:25 +0000
Message-ID: <154283.c1022198155@nixpkgs.nixlore.dev>
In-Reply-To: <154283@nixpkgs.nixlore.dev>
References: <154283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154283#issuecomment-1022198155
X-GitHub-Login: csabahenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @alyssais, I see that your commits  6ffb5079b285a8db67856cb3ea43bfbb08310eb5 547b5b7a73e8a780b6438cf1128388dbc51b002e  basically fix this issue so maybe this could be closed. Was your effort linked to or motivated by the current issue, or it's an independent efffort? Is there an issue where your work was tracked?

However, one thing is not clear, how to make ri documentation available with _nix-env_? `nix-env -i -A ruby.devdoc` does not make the trick.
