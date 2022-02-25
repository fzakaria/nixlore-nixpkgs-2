From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Sage: make it possible to extend the Python runtime environment with additional packages
Date: Fri, 25 Feb 2022 20:53:22 +0000
Message-ID: <161876.c1051258393@nixpkgs.nixlore.dev>
In-Reply-To: <161876@nixpkgs.nixlore.dev>
References: <161876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161876#issuecomment-1051258393
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Also, im contemplated on whether I should suggest that a withPackages function be placed in passthru. On one hand, I dont think it should disable tests, but on the other, running tests again would be annoying.

But, as you currently have it is great.
