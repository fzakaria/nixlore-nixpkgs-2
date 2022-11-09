From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3X: backport all old releases
Date: Wed, 09 Nov 2022 09:46:28 +0000
Message-ID: <198246.c1308484408@nixpkgs.nixlore.dev>
In-Reply-To: <198246@nixpkgs.nixlore.dev>
References: <198246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198246#issuecomment-1308484408
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think staging-22.05 would be the better choice, because I don't see how we would get around the huge rebuild count. Also I'm unsure about breakages, but we'll have to see I guess.
