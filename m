From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ena: 2.8.0 -> 2.8.2
Date: Fri, 03 Feb 2023 01:30:48 +0000
Message-ID: <214291.c1414589860@nixpkgs.nixlore.dev>
In-Reply-To: <214291@nixpkgs.nixlore.dev>
References: <214291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214291#issuecomment-1414589860
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed the broken notation is outdated.

> broken = kernel.kernelAtLeast "5.17";

It should be removed and re-checked.
