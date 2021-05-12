From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] auditwheel: init at 4.0.0
Date: Wed, 12 May 2021 12:13:53 +0000
Message-ID: <122607.c839721552@nixpkgs.nixlore.dev>
In-Reply-To: <122607@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607#issuecomment-839721552
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this is the wrong way, then why don't we remove all of its usage from nixpkgs?

It's a lot of work, but feel free to submit PRs. Also, it would break compatibility with existing overrides but that's a minor problem.

> It really makes it harder to learn how to do things right when nixpkgs is full with examples of bad usage.

Yes, that's a big problem with Nixpkgs. The lacking documentation makes it even worse.
