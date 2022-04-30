From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: call toString within hasInfix
Date: Sat, 30 Apr 2022 18:13:04 +0000
Message-ID: <170090.c1114030645@nixpkgs.nixlore.dev>
In-Reply-To: <170090@nixpkgs.nixlore.dev>
References: <170090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170090#issuecomment-1114030645
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to recover full backward compat might involve enough cases that the original perf rationale goes away. Should we revert until all this is figured out?
