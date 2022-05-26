From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix systemd-boot-builder dowgrade to fail
Date: Thu, 26 May 2022 10:31:52 +0000
Message-ID: <172849.r986027252@nixpkgs.nixlore.dev>
In-Reply-To: <172849@nixpkgs.nixlore.dev>
References: <172849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172849#pullrequestreview-986027252
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't feel comfortable reviewing that Python code.
If others think it's good, I have no objections to the change in general.
I added the backport label for 22.05 so we can get it on the release branch as well since we have already branched off.
