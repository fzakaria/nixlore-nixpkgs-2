From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netdata: bring RFC42 to health configuration
Date: Wed, 08 Mar 2023 04:52:38 +0000
Message-ID: <220047.c1459474261@nixpkgs.nixlore.dev>
In-Reply-To: <220047@nixpkgs.nixlore.dev>
References: <220047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220047#issuecomment-1459474261
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Izorkin You have `every` twice in your configuration 😇

It works now, didn't notice duplicate.

> As for splitting it into files, I'd rather not, because it's more code to maintain and there's no difference in operation.

OK. I thought it was easier to do than a single file.
