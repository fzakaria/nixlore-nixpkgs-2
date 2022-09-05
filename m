From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dippi: init at 4.0.0
Date: Mon, 05 Sep 2022 07:57:20 +0000
Message-ID: <176888.c1236662789@nixpkgs.nixlore.dev>
In-Reply-To: <176888@nixpkgs.nixlore.dev>
References: <176888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176888#issuecomment-1236662789
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you change the binary name from `com.github.cassidyjames.dippi` to just `dippi`? Thank you :)
> 
> Why need this? and how to do?

Since the app is called `dippi` it is easier to find and launch with just executing `dippi`. You could try to use `mv` to rename it or create an additional symlink
