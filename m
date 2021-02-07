From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gusmobile: init at unstable-2020-03-17
Date: Sun, 07 Feb 2021 02:13:40 +0000
Message-ID: <112245.c774577217@nixpkgs.nixlore.dev>
In-Reply-To: <112245@nixpkgs.nixlore.dev>
References: <112245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112245#issuecomment-774577217
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Thanks!

> agpl3Plus or agpl3Only?

not sure, I'll double check

> +    maintainers = [ jb55 ];
>
> Please add yourself as a maintainer in a separate commit with the message ``maintainers: add jb55``.

I am already a maintainer but it looks like I forgot to reference
`maintainers.jb55` here. I always do this... annoying that there's no
evaluation error at build time.
