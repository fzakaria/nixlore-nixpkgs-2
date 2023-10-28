From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add AF_UNIX to allowed address families
Date: Sat, 28 Oct 2023 07:16:33 +0000
Message-ID: <259846.c1783730168@nixpkgs.nixlore.dev>
In-Reply-To: <259846@nixpkgs.nixlore.dev>
References: <259846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259846#issuecomment-1783730168
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad to see better out-the-box support for v6-only! :)

What makes the lack of AF_UNIX uniquely impact IPv6 resolution, as described in https://github.com/NixOS/nixpkgs/issues/251502#issue-1867866738 ?
