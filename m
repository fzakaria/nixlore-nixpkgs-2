From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.0.5 -> 7.0.7
Date: Mon, 02 Jan 2023 15:30:07 +0000
Message-ID: <208609.r1233861546@nixpkgs.nixlore.dev>
In-Reply-To: <208609@nixpkgs.nixlore.dev>
References: <208609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208609#pullrequestreview-1233861546
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 208609` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python310Packages.pyres
- python39Packages.pyres

15 packages built:

- baserow
- discourse
- discourseAllPlugins
- mailman-web
- netbox
- python310Packages.django-q
- python310Packages.django-redis
- python310Packages.python-redis-lock
- python310Packages.ray
- python39Packages.django-q
- python39Packages.django-redis
- python39Packages.python-redis-lock
- python39Packages.ray
- redis
- suricata

redis-cli --version :heavy_check_mark:

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
