From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laminar: 0.8 -> 1.0
Date: Thu, 11 Feb 2021 10:33:12 +0000
Message-ID: <108334.c777348087@nixpkgs.nixlore.dev>
In-Reply-To: <108334@nixpkgs.nixlore.dev>
References: <108334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108334#issuecomment-777348087
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Thanks for picking up on this!
@andir Thanks for the solution.

I have decided to get rid of systemd units and the config file. Because they have no use. I also added myself as a maintainer for good measure.

Is this okay for you @KAction ?

Once this is merged I will approach the quest of upstreaming my laminar module.
