From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goodhosts: init at v1.1.1
Date: Mon, 25 Sep 2023 17:06:08 +0000
Message-ID: <256548.r1642645324@nixpkgs.nixlore.dev>
In-Reply-To: <256548@nixpkgs.nixlore.dev>
References: <256548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256548#pullrequestreview-1642645324
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I see you're still working on getting stuff to work with ofborg, so no need to address this before you've done that.

---

This fails to conform to [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

You should change it so that your first commit in this PR is just `maintainers: added <your handle>`, and then all the rest of your changes should be in a single commit `goodhosts-cli: init at 2.12.2`

You'll probably have to remove that merge as well. Good luck!
