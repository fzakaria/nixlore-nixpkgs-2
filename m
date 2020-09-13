From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] csvkit: fix build
Date: Sun, 13 Sep 2020 16:43:28 +0000
Message-ID: <97517.c691694939@nixpkgs.nixlore.dev>
In-Reply-To: <97517@nixpkgs.nixlore.dev>
References: <97517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97517#issuecomment-691694939
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think for master, this is fine, but for release-20.09 it's adding a new package, and affecting some others.

I was on vacation and only had a laptop, so I couldn't do large rebuilds
