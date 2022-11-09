From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] b2sum: unstable-2018-06-11 -> 20190724
Date: Wed, 09 Nov 2022 11:08:28 +0000
Message-ID: <198456.c1308587792@nixpkgs.nixlore.dev>
In-Reply-To: <198456@nixpkgs.nixlore.dev>
References: <198456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198456#issuecomment-1308587792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, getting rid of rec is an advantage.

Using rec is perfectly fine, not like it bites. Recursively changing everything is not always desirable especially if people use pname everywhere and then you change pname to add a ``-headless``.
