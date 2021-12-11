From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.mockito: 1.2.2 -> 1.3.0
Date: Sat, 11 Dec 2021 18:42:23 +0000
Message-ID: <148903.r829554419@nixpkgs.nixlore.dev>
In-Reply-To: <148903@nixpkgs.nixlore.dev>
References: <148903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148903#pullrequestreview-829554419
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/148903

4 packages failed to build:
python38Packages.robotframework-selenium2library python38Packages.robotframework-seleniumlibrary python39Packages.robotframework-selenium2library python39Packages.robotframework-seleniumlibrary

2 packages built:
python38Packages.mockito python39Packages.mockito
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
