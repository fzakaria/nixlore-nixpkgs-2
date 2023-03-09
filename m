From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add elfutils to fhsenv
Date: Thu, 09 Mar 2023 09:49:45 +0000
Message-ID: <216883.c1461685713@nixpkgs.nixlore.dev>
In-Reply-To: <216883@nixpkgs.nixlore.dev>
References: <216883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216883#issuecomment-1461685713
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was fixed upstream so we don't really _need_ to backport this. The fix should be in the beta runtime in steam now.

Specifically, please see https://github.com/ValveSoftware/steam-runtime/issues/562#issuecomment-1446942585 for how to test the solution in the Steam Linux Runtime - soldier beta ([more details about how to use the beta](https://github.com/ValveSoftware/steam-runtime/blob/master/doc/reporting-steamlinuxruntime-bugs.md#using-a-beta-or-an-older-version)).
