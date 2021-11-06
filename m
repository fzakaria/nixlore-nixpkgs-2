From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-aggregator: 1.8.1 -> 2.10, fix build
Date: Sat, 06 Nov 2021 05:09:20 +0000
Message-ID: <144808.c962396274@nixpkgs.nixlore.dev>
In-Reply-To: <144808@nixpkgs.nixlore.dev>
References: <144808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144808#issuecomment-962396274
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So maybe this is the issue.

It is quite possible that since this is a git tool, it assumes a git repository to run the tests.
