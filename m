From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 21:35:01 +0000
Message-ID: <109461.c761210697@nixpkgs.nixlore.dev>
In-Reply-To: <109461@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#issuecomment-761210697
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we take anything away from this than that you stop this behavior. It is not acceptable to push something to master except if it is an emergency fix. You have a pretty high chance to break evaluation or introduce something with a broken hash or a package that is buggy.

Sorry, if the choice is between "pushing to `master`" and "wasting a huge amount of time over nothing on a straightforward PR for packages I maintain", I'll be sure to take "push to `master`" every single time, with dessert, thanks.

> Also I suggested you some drive by whitespace changes which I am probably not even going to check if you just mark them as resolved.

Let me give a humble tip that, if you want to entice someone like me to file more PRs using the automation we have available, your first step can be to stop giving flippant "reviews" you don't even care to check up on yourself because the matter is so utterly inconsequential. Just a thought!
