From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [23.05] nixVersions: 2.15.0 -> 2.15.1, nixVersions: add 2.16.1, nixVersions.minver: init
Date: Wed, 07 Jun 2023 12:03:33 +0000
Message-ID: <236430.c1580669491@nixpkgs.nixlore.dev>
In-Reply-To: <236430@nixpkgs.nixlore.dev>
References: <236430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236430#issuecomment-1580669491
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also argue that you should not move `nixUnstable`, 2.16 has a lot of breaking changes, for example, I cannot rebuild my system with 2.16.0, so please keep it this way until we revisit this in some weeks.
