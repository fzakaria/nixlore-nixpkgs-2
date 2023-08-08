From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules/mk*Module: give resulting modules meaningful keys
Date: Tue, 08 Aug 2023 03:34:36 +0000
Message-ID: <245274.c1668854849@nixpkgs.nixlore.dev>
In-Reply-To: <245274@nixpkgs.nixlore.dev>
References: <245274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245274#issuecomment-1668854849
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should figure out the root problem in https://github.com/NixOS/nixpkgs/issues/245265 first. If that can be fixed there should be no need for this PR (unless it has another use case other than working around #245265)

Edit: Figured it out, see [my comment](https://github.com/NixOS/nixpkgs/issues/245265#issuecomment-1668894708) in the issue
