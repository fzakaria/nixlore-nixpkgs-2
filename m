From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Sun, 30 Aug 2020 11:29:23 +0000
Message-ID: <95854.r478192259@nixpkgs.nixlore.dev>
In-Reply-To: <95854@nixpkgs.nixlore.dev>
References: <95854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854#pullrequestreview-478192259
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for working on this. In general this looks pretty good, I added remarks to some nits and questions. Loving the test!

I'm also a bit torn by the node madness, but we certainly need to apply a cost-benefit equation for cases like this.

I'm already running the version by @puffnfresh and will test this update asap. If all goes well I think we'll be ready for 20.09.
