From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5: `fcitx5-with-addons` should wrap other commands
Date: Thu, 17 Feb 2022 10:00:43 +0000
Message-ID: <160437.c1042771789@nixpkgs.nixlore.dev>
In-Reply-To: <160437@nixpkgs.nixlore.dev>
References: <160437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160437#issuecomment-1042771789
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>If you want to make fcitx5-configtool as your proposal, you can wrap other scripts like fcitx5 in fcitx5-with-addons. PR is welcome.

Yep, I was just arguing that the status quo seemed like a foot-gun, and questioning whether this is intended behavior. I'd be fine opening a PR.

I guess I'll rename this issue to something like "`fcitx5-with-addons` should wrap other commands" and change the original post to reflect that? If that's not considered a bug, I guess this issue can be closed until I (or somebody else) makes a PR.
