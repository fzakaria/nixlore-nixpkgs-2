From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.noisetorch.enable option doesn't add noisetorch package to environment.systemPackages
Date: Wed, 03 Aug 2022 21:11:31 +0000
Message-ID: <183069.c1204487792@nixpkgs.nixlore.dev>
In-Reply-To: <183069@nixpkgs.nixlore.dev>
References: <183069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183069#issuecomment-1204487792
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in the PR, isn't bad practice to have duplicate entries in PATH for the application only to add the missing desktop file?
