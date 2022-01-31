From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jellyfish: 0.8.9 -> 0.9.0
Date: Mon, 31 Jan 2022 18:22:15 +0000
Message-ID: <154212.r868252005@nixpkgs.nixlore.dev>
In-Reply-To: <154212@nixpkgs.nixlore.dev>
References: <154212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154212#pullrequestreview-868252005
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/154212

2 packages failed to build:
python310Packages.textacy python39Packages.textacy

8 packages built:
beets beetsExternalPlugins.alternatives beetsExternalPlugins.copyartifacts beetsExternalPlugins.extrafiles python310Packages.jellyfish python310Packages.us python39Packages.jellyfish python39Packages.us
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
