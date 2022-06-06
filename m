From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.TclpTk: init at 1.09
Date: Mon, 06 Jun 2022 11:09:57 +0000
Message-ID: <175775.r996466758@nixpkgs.nixlore.dev>
In-Reply-To: <175775@nixpkgs.nixlore.dev>
References: <175775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175775#pullrequestreview-996466758
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there!

`TextLevenshteinXS` and `WebServiceValidatorHTMLW3C` do not seem to be dependencies of `TclpTk` afaik. Would it be better to set up separate PRs for those?
