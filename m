From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.django_4: 4.2 -> 4.2.1
Date: Thu, 04 May 2023 20:27:02 +0000
Message-ID: <229894.c1535368206@nixpkgs.nixlore.dev>
In-Reply-To: <229894@nixpkgs.nixlore.dev>
References: <229894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229894#issuecomment-1535368206
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get that too - looks like `tandoor-recipes` is misusing `FileField` in exactly the way the CVE details.
