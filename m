From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Mon, 01 Aug 2022 06:50:04 +0000
Message-ID: <176557.rc934190633@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc932754110@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc932754110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r934190633
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -643,7 +643,7 @@ Here are examples of package tests:

Yeah, you're right. What really confuses me though is the cyclic dependency of `nixpkgs` on NixOS code here, but that is an unrelated issue.
