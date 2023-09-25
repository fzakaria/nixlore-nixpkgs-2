From: "MTRNord" <MTRNord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.apipkg` build failure on x86_64-linux as of `e3f7ddd4`
Date: Mon, 25 Sep 2023 11:50:56 +0000
Message-ID: <236949.c1733511050@nixpkgs.nixlore.dev>
In-Reply-To: <236949@nixpkgs.nixlore.dev>
References: <236949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236949#issuecomment-1733511050
X-GitHub-Login: MTRNord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that https://github.com/NixOS/nixpkgs/commit/9ffff4d5403e0e5ce46862578d9872763aa86e72 pulled this package into my tree. I will see if downgrading helps me.
