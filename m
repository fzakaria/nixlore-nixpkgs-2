From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: dynamic inotify watches or higher defaults
Date: Wed, 23 Jun 2021 04:00:35 +0000
Message-ID: <126777.r690191051@nixpkgs.nixlore.dev>
In-Reply-To: <126777@nixpkgs.nixlore.dev>
References: <126777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126777#pullrequestreview-690191051
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think it's great.
Small nit would be making it a `let` variable or a re-usable variable for INT_MAX.
(Probably re-used elsewhere)

Reviewed-by: fzakaria <fzakaria@users.noreply.github.com>
