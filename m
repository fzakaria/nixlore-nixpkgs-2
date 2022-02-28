From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [docs] Define backport criteria
Date: Mon, 28 Feb 2022 07:38:29 +0000
Message-ID: <125701.c1053972410@nixpkgs.nixlore.dev>
In-Reply-To: <125701@nixpkgs.nixlore.dev>
References: <125701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125701#issuecomment-1053972410
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know I'm very late, but the formulation
> - Version updates which include new functionality (but no breaking changes)

seems a bit too permissive to me.  I read it as basically allowing arbitrarily large and risky updates, assuming they don't contain (intentional/known) incompatibilities.
