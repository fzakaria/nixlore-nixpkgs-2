From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 03 Jun 2022 10:56:51 +0000
Message-ID: <175919.c1145845069@nixpkgs.nixlore.dev>
In-Reply-To: <175919@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#issuecomment-1145845069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most real-world setups will still need to use extraConfig to configure their actual notification services like mail, pushover, slack or whatever. As there are [quite a few options here](https://healthchecks.io/docs/self_hosted_configuration/) I personally don't think it makes sense add NixOS options for each and every one. What do you think?

That should be a generic settings style configuration option.
