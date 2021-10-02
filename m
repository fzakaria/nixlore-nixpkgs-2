From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juju: 2.9.10 -> 2.9.11
Date: Sat, 02 Oct 2021 13:59:36 +0000
Message-ID: <135177.r769497354@nixpkgs.nixlore.dev>
In-Reply-To: <135177@nixpkgs.nixlore.dev>
References: <135177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135177#pullrequestreview-769497354
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change looks good.

> - LP #1905703 5 juju 2.8.6 - resource download very slow
> - LP #1922789 - snap upgrading mongodb causes controller to hang without restarting mongod
> - LP #1938736 - OpenStack provider: retry-provisioning doesn’t work for `Quota exceeded for ...`

Build result looks good, able to enter the interactive shell, cannot test further.
