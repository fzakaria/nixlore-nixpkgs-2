From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Tue, 18 May 2021 17:37:03 +0000
Message-ID: <122687.c843389144@nixpkgs.nixlore.dev>
In-Reply-To: <122687@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#issuecomment-843389144
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the same error. The word "Worker" in the logs makes me suspicious that it is because of the commit which forced me to rebase...
