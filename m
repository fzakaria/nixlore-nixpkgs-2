From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tachyon: disable threading on aarch64 to avoid sage test hangs
Date: Mon, 29 Mar 2021 13:50:25 +0000
Message-ID: <117465.c809393070@nixpkgs.nixlore.dev>
In-Reply-To: <117465@nixpkgs.nixlore.dev>
References: <117465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117465#issuecomment-809393070
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau I am not in a hurry at all to get this merged as I don't even have access to an aarch64 system, but I thought I'd send a "this is ready (for feedback, at least)" ping just because you probably got a billion emails from my force pushes while this PR was still a draft. This fixes Sage aarch64 tests on ofBorg.
