From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Enable networkd by default
Date: Thu, 16 Mar 2023 02:32:09 +0000
Message-ID: <202488.c1471190556@nixpkgs.nixlore.dev>
In-Reply-To: <202488@nixpkgs.nixlore.dev>
References: <202488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202488#issuecomment-1471190556
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

super stoked for this!

I have been using the networkd backend for a while now and it is rock solid. Might be worth adding some docs about how `networking.<interface>` and `systemd.network.networks.<interface>` are related. I found this confusing at first. I would be happy to write something, unless there is any objection.
