From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: git-of-theseus
Date: Sun, 27 Apr 2025 09:35:26 +0000
Message-ID: <140211.c2833353804@nixpkgs.nixlore.dev>
In-Reply-To: <140211@nixpkgs.nixlore.dev>
References: <140211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140211#issuecomment-2833353804
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repository has not been updated in two years and states:

> [Markovtsev Vadim](https://twitter.com/tmarkhor) implemented a very similar analysis that claims to be 20%-6x faster than Git of Theseus. It's named [Hercules](https://github.com/src-d/hercules) and there's a great [blog post](https://web.archive.org/web/20180918135417/https://blog.sourced.tech/post/hercules.v4/) about all the complexity going into the analysis of Git history.

So I would suggest to package Hercules instead. (Which was also not updated in 3 years, but looks feature-complete.)
