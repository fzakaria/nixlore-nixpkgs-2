From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arj: init at 3.10.22
Date: Tue, 20 Jul 2021 07:23:13 +0000
Message-ID: <130647.c883159551@nixpkgs.nixlore.dev>
In-Reply-To: <130647@nixpkgs.nixlore.dev>
References: <130647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130647#issuecomment-883159551
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the `arj.passthru.tests` on `x86_64-darwin` checks remains stuck which is an infrastructure issue.

However, I don't see any further problems.
