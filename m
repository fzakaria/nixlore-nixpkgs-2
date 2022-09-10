From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.zigpy-deconz: 0.18.0 -> 0.18.1
Date: Sat, 10 Sep 2022 15:43:04 +0000
Message-ID: <190628.r1103147182@nixpkgs.nixlore.dev>
In-Reply-To: <190628@nixpkgs.nixlore.dev>
References: <190628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190628#pullrequestreview-1103147182
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/190628

1 package failed to build:
home-assistant-component-tests.zha

3 packages built:
home-assistant-component-tests.homeassistant_yellow python310Packages.zigpy-deconz python39Packages.zigpy-deconz
```

failure is from a deprecation warning

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
