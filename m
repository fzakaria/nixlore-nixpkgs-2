From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.equinix: init at 1.5.0
Date: Mon, 27 Jun 2022 02:21:32 +0000
Message-ID: <177947.c1166758259@nixpkgs.nixlore.dev>
In-Reply-To: <177947@nixpkgs.nixlore.dev>
References: <177947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177947#issuecomment-1166758259
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the `nixpkgs-review` problem.

Merging this as it is the replacement for the now deprecated `metal` provider and I think changing how the overrides themselves work is tangential to this PR.

While I don't see much benefit in changing away from what we have currently I'm not opposed to it so feel free to open a PR for it or we can keep talking here.
