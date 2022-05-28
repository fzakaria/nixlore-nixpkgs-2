From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix systemd-boot-builder dowgrade to fail
Date: Sat, 28 May 2022 11:12:34 +0000
Message-ID: <172849.r988493468@nixpkgs.nixlore.dev>
In-Reply-To: <172849@nixpkgs.nixlore.dev>
References: <172849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172849#pullrequestreview-988493468
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this will work.

One more nit, regarding the regex parsing. It didn't originate in this pull request, but since you're touching it we might as well.
