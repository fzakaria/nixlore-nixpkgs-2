From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg-config: prepend added flags
Date: Tue, 24 Jan 2023 15:06:41 +0000
Message-ID: <207294.c1402097667@nixpkgs.nixlore.dev>
In-Reply-To: <207294@nixpkgs.nixlore.dev>
References: <207294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207294#issuecomment-1402097667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The rebuilds are not an issue (they'll only delay getting to channels). I personally just don't have much confidence about the probability that this change of order could also break someone else's setup.

Also backporting should not break packages and require time from us fixing them.
