From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update tmux-resurrect and tmux-continuum
Date: Wed, 28 Oct 2020 22:17:25 +0000
Message-ID: <101971.r519118780@nixpkgs.nixlore.dev>
In-Reply-To: <101971@nixpkgs.nixlore.dev>
References: <101971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101971#pullrequestreview-519118780
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contribution :bow:, I have added several comments I hope we can address.

Also could we split each plugin update into its own commits with the template message below (in accordance with [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md)):
```
tmuxPlugins.continuum: unstable-2018-02-23 -> xxx
```
