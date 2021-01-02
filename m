From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.dulwich: 0.20.14 -> 0.20.15
Date: Sat, 02 Jan 2021 16:01:15 +0000
Message-ID: <107452.c753490473@nixpkgs.nixlore.dev>
In-Reply-To: <107452@nixpkgs.nixlore.dev>
References: <107452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107452#issuecomment-753490473
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the updates causes a massive rebuild. Can you please split the PR into 4 different PRs so we can review/accept them individually?

The one (or ones) causing this massive rebuild will be targeted against the `staging` branch.
