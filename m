From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halide: Enable on platforms.all
Date: Wed, 20 Jan 2021 13:48:06 +0000
Message-ID: <110106.c763616630@nixpkgs.nixlore.dev>
In-Reply-To: <110106@nixpkgs.nixlore.dev>
References: <110106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110106#issuecomment-763616630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think 10.0 is old enough it wouldn’t support m1 macs, and iOS probably isn’t supported as a host architecture.

I am pretty sure that most packages in nixpkgs do not account for those arches at all.

Also please change the PR title and commit message to ``halide: Enable on x86_64-darwin``
