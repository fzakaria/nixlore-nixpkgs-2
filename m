From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquibase: add support for Amazon Redshift
Date: Fri, 29 Apr 2022 19:09:12 +0000
Message-ID: <150966.r958139461@nixpkgs.nixlore.dev>
In-Reply-To: <150966@nixpkgs.nixlore.dev>
References: <150966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150966#pullrequestreview-958139461
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! I think there's good arguments for both sides of the `_` vs `-` issue. It would probably be "cleanest" to fix the other packages as well, but that would break things unnecessarily. I'll merge this as-is, I hope you don't mind @roberth.

Reviewed-by: timokau <timokau@users.noreply.github.com>
