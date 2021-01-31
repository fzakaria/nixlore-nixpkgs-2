From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] tcsh: broken source links due to newer version
Date: Sun, 31 Jan 2021 04:04:54 +0000
Message-ID: <111271.c770321890@nixpkgs.nixlore.dev>
In-Reply-To: <111271@nixpkgs.nixlore.dev>
References: <111271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111271#issuecomment-770321890
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done. Thanks!

I guess the master branch should probably have both the regular and old URLs. I've seen this in other packages. That way, when a version is moved to old, the downloads still keep working.
