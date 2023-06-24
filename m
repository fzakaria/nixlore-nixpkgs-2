From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sequoia: 0.28.0 -> 0.30.1
Date: Sat, 24 Jun 2023 09:32:31 +0000
Message-ID: <237698.c1605334356@nixpkgs.nixlore.dev>
In-Reply-To: <237698@nixpkgs.nixlore.dev>
References: <237698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237698#issuecomment-1605334356
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you put a line in the release notes that the python bindings were removed? 
> 
> Instead of removing the sequoia attributes from python packages, could you put a `throw` in `python-aliases.nix` saying that it was removed?

done. i figured something like that needed to happen, but didn't know the norms: thanks for pointing me to the right place :)
