From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: fix writing to `$HOME` directory
Date: Mon, 02 May 2022 07:01:42 +0000
Message-ID: <170892.c1114554423@nixpkgs.nixlore.dev>
In-Reply-To: <170892@nixpkgs.nixlore.dev>
References: <170892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170892#issuecomment-1114554423
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> HOME=$(mktemp -d)

Agree, much better :-)
