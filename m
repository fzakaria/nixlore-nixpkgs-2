From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mime-types: drop, gentoo replaced it with mailcap, marked for removal
Date: Wed, 26 Jan 2022 16:13:05 +0000
Message-ID: <156082.c1022354361@nixpkgs.nixlore.dev>
In-Reply-To: <156082@nixpkgs.nixlore.dev>
References: <156082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156082#issuecomment-1022354361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks like go uses this package

go is already using mailcap, yes. They are technically mostly identically and mime-types can be replaced with mailcap. The only difference is that mailcap is more up to date and also has two or three other files.
