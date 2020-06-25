From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipse: add eclipse-committers
Date: Thu, 25 Jun 2020 18:48:42 +0000
Message-ID: <91500.r437767995@nixpkgs.nixlore.dev>
In-Reply-To: <91500@nixpkgs.nixlore.dev>
References: <91500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91500#pullrequestreview-437767995
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just a newcomer and an `eclipse-java` user.

It is built successfully and it works well.
I'm not familiar with `eclipse-committers`, but it opens my Java-Maven project rightly.

It would be beneficial for people who need this package.

Terminal output:
```
[nix-shell:~/.cache/nixpkgs-review/pr-91500]$ ./results/eclipses.eclipse-committers/bin/eclipse 
SLF4J: Failed to load class "org.slf4j.impl.StaticLoggerBinder".
SLF4J: Defaulting to no-operation (NOP) logger implementation
SLF4J: See http://www.slf4j.org/codes.html#StaticLoggerBinder for further details.

```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
