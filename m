From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mockito: 1.3.0 -> 1.3.1
Date: Wed, 15 Jun 2022 04:48:13 +0000
Message-ID: <177711.r1006860366@nixpkgs.nixlore.dev>
In-Reply-To: <177711@nixpkgs.nixlore.dev>
References: <177711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177711#pullrequestreview-1006860366
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/177711

4 packages failed to build:
python310Packages.robotframework-selenium2library python310Packages.robotframework-seleniumlibrary python39Packages.robotframework-selenium2library python39Packages.robotframework-seleniumlibrary

2 packages built:
python310Packages.mockito python39Packages.mockito
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
