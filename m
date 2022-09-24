From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 1.13.1 -> 1.13.2
Date: Sat, 24 Sep 2022 07:12:37 +0000
Message-ID: <192161.r1119188952@nixpkgs.nixlore.dev>
In-Reply-To: <192161@nixpkgs.nixlore.dev>
References: <192161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192161#pullrequestreview-1119188952
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and works fine on my end. This release includes fixes for CVE-2021-41803.

Result of `nixpkgs-review pr 192161` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- consul

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
