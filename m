From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Draft] Make python310Packages usable
Date: Tue, 13 Oct 2020 09:26:34 +0000
Message-ID: <100389.c707615272@nixpkgs.nixlore.dev>
In-Reply-To: <100389@nixpkgs.nixlore.dev>
References: <100389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100389#issuecomment-707615272
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, this has been raised already:
https://github.com/pypa/packaging/issues/308
https://github.com/python/cpython/pull/20333

I took the patch from the pull request, filtered out all the windows specific items, and added it
