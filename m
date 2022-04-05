From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Tue, 05 Apr 2022 21:34:23 +0000
Message-ID: <166879.c1089383851@nixpkgs.nixlore.dev>
In-Reply-To: <166879@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#issuecomment-1089383851
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So many packages fail to build when you add `autoreconfHook`, it's depressing -- unless there is some secret magic trick I'm unaware of.

Here's a great example: https://github.com/NixOS/nixpkgs/pull/163401#issuecomment-1072040524
