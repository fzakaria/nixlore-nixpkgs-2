From: "LuisChDev" <LuisChDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg fails to start in newer NixOS (>= 21.05) on a machine with a broken display and an external screen
Date: Wed, 01 Sep 2021 03:22:05 +0000
Message-ID: <136138.c909841945@nixpkgs.nixlore.dev>
In-Reply-To: <136138@nixpkgs.nixlore.dev>
References: <136138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136138#issuecomment-909841945
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps surprisingly, this can be reproduced with a barebones setup - [This](https://pastebin.com/pJn0UKBd) is the config I just used when reinstalling the system. Notice that there's barely anything going on, not even network access, only a user and three programs.

I still have to try using that option, maybe tomorrow.
