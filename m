From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] coturn: apply patch for CVE-2020-26262
Date: Mon, 11 Jan 2021 21:47:05 +0000
Message-ID: <109043.c758245920@nixpkgs.nixlore.dev>
In-Reply-To: <109043@nixpkgs.nixlore.dev>
References: <109043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109043#issuecomment-758245920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If so, can we keep them disabled?

Why should we disable features?

The release also contained two nullpointer dereferences. I would prefer shipping an official version instead of a custom patched one even if it container a feature or two.
