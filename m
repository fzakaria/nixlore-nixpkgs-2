From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py3c: unconditionally drop -Werror (fix gcc-11 build)
Date: Wed, 29 Sep 2021 21:48:07 +0000
Message-ID: <139748.c930569651@nixpkgs.nixlore.dev>
In-Reply-To: <139748@nixpkgs.nixlore.dev>
References: <139748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139748#issuecomment-930569651
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> don't know why, py3c ? null should default to null AFAIU

It can't without you overriding it to null.
