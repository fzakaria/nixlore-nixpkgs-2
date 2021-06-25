From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profile-sync-daemon: 6.42 -> 6.44
Date: Fri, 25 Jun 2021 05:25:25 +0000
Message-ID: <110220.r692459543@nixpkgs.nixlore.dev>
In-Reply-To: <110220@nixpkgs.nixlore.dev>
References: <110220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110220#pullrequestreview-692459543
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

checked changes: https://github.com/graysky2/profile-sync-daemon/compare/v6.42...v6.44
checked issues: no issues open that show issues

the darwin build is already failing
```
hydra-check --arch x86_64-darwin profile-sync-daemon
Build Status for nixpkgs.profile-sync-daemon.x86_64-darwin on unstable
⚠ This job is not a member of the latest evaluation of its jobset. This means it was removed or had an evaluation error.
```

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
