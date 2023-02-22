From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.radian: init at 0.6.4 and provide radianWrapper
Date: Wed, 22 Feb 2023 03:52:36 +0000
Message-ID: <217517.r1308478956@nixpkgs.nixlore.dev>
In-Reply-To: <217517@nixpkgs.nixlore.dev>
References: <217517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217517#pullrequestreview-1308478956
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we hardcode the path to `R` in https://github.com/randy3k/rchitect/blob/7c0d72aa3fbb5c7dc42ff3ae43c2346bd0ce5a39/rchitect/utils.py#L74?

Please split this into one commit per package.
