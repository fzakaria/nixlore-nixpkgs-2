From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] python3Packages.pikepdf: add patch for CVE-2021-29421
Date: Tue, 20 Apr 2021 15:34:23 +0000
Message-ID: <119787.c823372164@nixpkgs.nixlore.dev>
In-Reply-To: <119787@nixpkgs.nixlore.dev>
References: <119787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119787#issuecomment-823372164
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this still seems to segfault during tests. however, the stacktrace doesn't seem meaningful
