From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Thu, 09 Jul 2020 10:26:30 +0000
Message-ID: <92782.c656046340@nixpkgs.nixlore.dev>
In-Reply-To: <92782@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#issuecomment-656046340
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR also adds a new file for the custom version of `mosquitto` used by netdata. I was unsure if it makes sense for that package to have a `meta` section, so I have left it out of the initial PR. Also, the maintainer for the Netdata package @lethalman has seemingly been inactive for almost three years.
