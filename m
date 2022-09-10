From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.zha-quirks: 0.0.78 -> 0.0.79
Date: Sat, 10 Sep 2022 15:43:40 +0000
Message-ID: <190627.r1103147234@nixpkgs.nixlore.dev>
In-Reply-To: <190627@nixpkgs.nixlore.dev>
References: <190627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190627#pullrequestreview-1103147234
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/190627

1 package failed to build:
home-assistant-component-tests.zha

3 packages built:
home-assistant-component-tests.homeassistant_yellow python310Packages.zha-quirks python39Packages.zha-quirks
```

failure is from deprecation warning

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
