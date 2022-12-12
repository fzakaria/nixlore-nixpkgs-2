From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.python-nomad: 1.4.1 -> 1.5.0
Date: Mon, 12 Dec 2022 15:10:22 +0000
Message-ID: <205371.r1213763133@nixpkgs.nixlore.dev>
In-Reply-To: <205371@nixpkgs.nixlore.dev>
References: <205371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205371#pullrequestreview-1213763133
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes from https://github.com/jrxFive/python-nomad/releases/tag/1.5.0 (for PR links go to source):

> - Add namespace agrument support for get_allocations and get_deployments endpoints 
> - Add Python 3.10 support
> - Add support for pre-populated Sessions
> - Add scaling policy endpoint
> - Drop Python 3.5 support
> - Up requests lib version
> - Add support for /var and /vars endpoints
> - Add support for /search endpoint

No issues found while building and testing locally with Python 3.7 on Linux.

Reviewed-by: xbreak <xbreak@users.noreply.github.com>
