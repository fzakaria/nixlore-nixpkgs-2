From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] tomb: 2.7 -> 2.8.1
Date: Sat, 19 Dec 2020 22:50:09 +0000
Message-ID: <107226.c748535797@nixpkgs.nixlore.dev>
In-Reply-To: <107226@nixpkgs.nixlore.dev>
References: <107226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107226#issuecomment-748535797
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR does not fit CONTRIBUTING.md - backported patches need to be cherry-picked from the master branch using `git cherry-pick -x`. That also means the PR to master needs to be merged first before doing a backport.
