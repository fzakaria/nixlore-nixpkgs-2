From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.kubernetes: 2.1.0 -> 2.4.1, remove kubernetes-alpha
Date: Thu, 05 Aug 2021 09:53:15 +0000
Message-ID: <132755.c893324629@nixpkgs.nixlore.dev>
In-Reply-To: <132755@nixpkgs.nixlore.dev>
References: <132755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132755#issuecomment-893324629
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a `throw`, so people using `kubernetes-alpha` right now get a heads-up.
