From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pytest-order: 1.0.1 -> 1.1.0
Date: Mon, 13 Mar 2023 10:32:37 +0000
Message-ID: <220943.r1336684853@nixpkgs.nixlore.dev>
In-Reply-To: <220943@nixpkgs.nixlore.dev>
References: <220943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220943#pullrequestreview-1336684853
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Locally the change seems trivially correct. The upstream change seems sensible. It removes support for old python versions which we weren't supporting anyway. Doesn't seem to break anything in my use cases. LGTM.

Reviewed-by: jacg <jacg@users.noreply.github.com>
