From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semiphemeral: init at 0.6
Date: Sun, 25 Apr 2021 21:50:45 +0000
Message-ID: <120619.r644184691@nixpkgs.nixlore.dev>
In-Reply-To: <120619@nixpkgs.nixlore.dev>
References: <120619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120619#pullrequestreview-644184691
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You should set `doCheck = false` and add a comment since upstream seems to have no tests.
