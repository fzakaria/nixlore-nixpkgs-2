From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logrotate: cleanup legacy options
Date: Sat, 09 Jul 2022 01:26:38 +0000
Message-ID: <164169.c1179453961@nixpkgs.nixlore.dev>
In-Reply-To: <164169@nixpkgs.nixlore.dev>
References: <164169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164169#issuecomment-1179453961
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had forgotten about this and thought it had been merged... I've updated the release notes to make it mergable again.

I also rebased this on top of #180778 which is a simple fix for when sandbox is off -- happy to take that out but figuring it'll be less work to merge it all in one go and close the other PR as it's almost trivial

EDIT: other PR got merged as is without rebasing so we're back where we started :)
