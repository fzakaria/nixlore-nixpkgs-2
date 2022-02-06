From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncssh: 2.8.1 -> 2.9.0
Date: Sun, 06 Feb 2022 21:22:44 +0000
Message-ID: <158337.c1030917285@nixpkgs.nixlore.dev>
In-Reply-To: <158337@nixpkgs.nixlore.dev>
References: <158337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158337#issuecomment-1030917285
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test seems to hang on aarch64-darwin.
```
[1/0/17 built] building python3.9-asyncssh-2.9.0 (pytestCheckPhase): ...............................................                          [ 48%]
```

EDIT: makes progress but takes a long time
