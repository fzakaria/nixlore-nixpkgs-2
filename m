From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] terraform: 1.2.0 -> 1.2.1
Date: Wed, 01 Jun 2022 06:49:01 +0000
Message-ID: <175701.c1143183134@nixpkgs.nixlore.dev>
In-Reply-To: <175701@nixpkgs.nixlore.dev>
References: <175701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175701#issuecomment-1143183134
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like this to be backported to fix a regression introduced in 1.2.0: https://github.com/hashicorp/terraform/issues/31081. The changelog from 1.2.0 to 1.2.1 (https://github.com/hashicorp/terraform/releases/tag/v1.2.1) seems minimal, so I think this backport is acceptable.
