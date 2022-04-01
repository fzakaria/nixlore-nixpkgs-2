From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 112: cosign-1.3.0: 1 advisory [3.3]
Date: Fri, 01 Apr 2022 14:54:45 +0000
Message-ID: <166626.c1085998800@nixpkgs.nixlore.dev>
In-Reply-To: <166626@nixpkgs.nixlore.dev>
References: <166626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166626#issuecomment-1085998800
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the precondition being push/pull permissions on the container infrastructure and the resulting low CVSSv3 score of 3.3 I think it's okay to ignore this for release-21.11 if it is problematic to backport in a non-breaking way.
