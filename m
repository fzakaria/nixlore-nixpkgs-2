From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk+: refactor name
Date: Tue, 20 Oct 2020 09:07:20 +0000
Message-ID: <100947.c712708017@nixpkgs.nixlore.dev>
In-Reply-To: <100947@nixpkgs.nixlore.dev>
References: <100947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100947#issuecomment-712708017
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>@7c6f434c So I need to change it to use `passthru`?

I am OK with zero-rebuilds `passthru` merge to `master`, or many-rebuidls direct approach to `staging` (that will take a few weeks to reach `master`, I guess).
