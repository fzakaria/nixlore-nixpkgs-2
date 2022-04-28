From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ooniprobe-cli: init at 3.14.2
Date: Thu, 28 Apr 2022 22:59:47 +0000
Message-ID: <169277.c1112729688@nixpkgs.nixlore.dev>
In-Reply-To: <169277@nixpkgs.nixlore.dev>
References: <169277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169277#issuecomment-1112729688
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarathms It's an issue specific to how Yarn packages are handled in Nixpkgs.
But you could tell use whether to call the package ooniprobe-cli or ooni-probe-cli (and analogously for -desktop).
