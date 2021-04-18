From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] python3Packages.pikepdf: add patch for CVE-2021-29421
Date: Sun, 18 Apr 2021 20:50:51 +0000
Message-ID: <119787.c822059190@nixpkgs.nixlore.dev>
In-Reply-To: <119787@nixpkgs.nixlore.dev>
References: <119787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119787#issuecomment-822059190
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a segfault during the test suite, but the stack trace isn't very insightful as to why
