From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlify-cli: Upgrade to nodejs_18
Date: Thu, 18 May 2023 19:30:29 +0000
Message-ID: <232617.r1433330953@nixpkgs.nixlore.dev>
In-Reply-To: <232617@nixpkgs.nixlore.dev>
References: <232617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232617#pullrequestreview-1433330953
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I manually tested on aarch64-darwin and x86_64-darwin since ofborg still hasn't gotten around to it. It builds fine, but that test is broken on darwin, both from this PR and from master (so it's not a regression)

Thanks for handling this!

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
