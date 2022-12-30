From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pacemaker doesn't appear to be fully functional in general after restarting and ocf resources don't work
Date: Fri, 30 Dec 2022 00:26:04 +0000
Message-ID: <207891.c1367656855@nixpkgs.nixlore.dev>
In-Reply-To: <207891@nixpkgs.nixlore.dev>
References: <207891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207891#issuecomment-1367656855
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think I figured it all out, was a lot of silly old shell shenanigans involving backticks and other nonsense the last pr fixes everything I found for IPaddr2 at least.
