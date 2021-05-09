From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.csvw: 1.10.2 -> 1.11.0
Date: Sun, 09 May 2021 01:29:14 +0000
Message-ID: <122280.r655032911@nixpkgs.nixlore.dev>
In-Reply-To: <122280@nixpkgs.nixlore.dev>
References: <122280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122280#pullrequestreview-655032911
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch, unrelated tensorflow failure
```
https://github.com/NixOS/nixpkgs/pull/122280

1 package failed to build:
tts

8 packages built:
python38Packages.clldutils python38Packages.csvw python38Packages.phonemizer python38Packages.segments python39Packages.clldutils python39Packages.csvw python39Packages.phonemizer python39Packages.segments
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
