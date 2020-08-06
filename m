From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dependabot: automatically update github actions
Date: Thu, 06 Aug 2020 17:40:53 +0000
Message-ID: <94285.c670077169@nixpkgs.nixlore.dev>
In-Reply-To: <94285@nixpkgs.nixlore.dev>
References: <94285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94285#issuecomment-670077169
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, it seems that this runs on forks as well. It appears that if the master branch of your fork contains this commit, your fork starts getting dependabot PRs, and I can't find a way to turn it off.
