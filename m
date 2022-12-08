From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipath-tools: 0.8.3 -> 0.9.3
Date: Thu, 08 Dec 2022 20:50:17 +0000
Message-ID: <199710.c1343336028@nixpkgs.nixlore.dev>
In-Reply-To: <199710@nixpkgs.nixlore.dev>
References: <199710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199710#issuecomment-1343336028
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke the test/module, because `multipath_dir` was dropped.
