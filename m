From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: fix cross compile
Date: Fri, 26 Aug 2022 02:09:11 +0000
Message-ID: <188340.c1227963947@nixpkgs.nixlore.dev>
In-Reply-To: <188340@nixpkgs.nixlore.dev>
References: <188340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188340#issuecomment-1227963947
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 188340` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.pyres
- python39Packages.pyres

  1 package failed to build:

- baserow

  13 packages built:

- discourse
- discourseAllPlugins
- mailman-web
- netbox
- paperless-ngx
- python310Packages.django-q
- python310Packages.django-redis
- python310Packages.python-redis-lock
- python39Packages.django-q
- python39Packages.django-redis
- python39Packages.python-redis-lock
- redis
- suricata
