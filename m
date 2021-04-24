From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmce: 21.0.0 -> 21.2.0
Date: Sat, 24 Apr 2021 09:39:51 +0000
Message-ID: <120072.c826065682@nixpkgs.nixlore.dev>
In-Reply-To: <120072@nixpkgs.nixlore.dev>
References: <120072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120072#issuecomment-826065682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you would need to exclude that platform conditionally. Then the broken can be removed, too.
