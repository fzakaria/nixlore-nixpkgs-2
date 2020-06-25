From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flake8: fix dependencies
Date: Thu, 25 Jun 2020 11:50:45 +0000
Message-ID: <90366.c649492869@nixpkgs.nixlore.dev>
In-Reply-To: <90366@nixpkgs.nixlore.dev>
References: <90366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90366#issuecomment-649492869
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just be patient, the change is in staging-next by now and will end up in master in a couple of days of nothing strange happens.

That's not the problem for me I switched to python3.8 version, I just thought that broken version slipped into master by mistake

> not into staging-next because it would cause too big of a rebuild for no real gain

so am I right that we can ship a (partially) broken version to master from time to time if the fix requires big rebuilds or something else?
