From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebot: init at 4.9.1
Date: Wed, 09 Sep 2020 13:17:38 +0000
Message-ID: <97298.r484997419@nixpkgs.nixlore.dev>
In-Reply-To: <97298@nixpkgs.nixlore.dev>
References: <97298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97298#pullrequestreview-484997419
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Builds via ``nix-review``:

```
https://github.com/NixOS/nixpkgs/pull/97298
1 package built:
filebot

[nix-shell:~/.cache/nixpkgs-review/pr-97298-1]$ filebot -version
/nix/store/38a8m235x6q0qhcjrl65xvgmw6icwa88-filebot-4.9.1/opt/.filebot.sh-wrapped: line 36: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
FileBot 4.9.1 (r7372) / OpenJDK Runtime Environment 11.0.8 / Linux 4.19.104-microsoft-standard (amd64)
```

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
