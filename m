From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sasquatch: 4.4 -> 4.5.1-1
Date: Wed, 11 Sep 2024 18:45:23 +0000
Message-ID: <219169.c2344421697@nixpkgs.nixlore.dev>
In-Reply-To: <219169@nixpkgs.nixlore.dev>
References: <219169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219169#issuecomment-2344421697
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested a build (`nixpkgs-review` seems a bit confused however) with the new changes, seems to be working alright.

Output of `nixpkgs-review` : 
```
8 packages removed:
binwalk (†2.4.2) diffoscope (†277) ghidraninja-ghidra-scripts-unstable (†2020-10-07) python3.11-binwalk (†2.4.2) python3.11-binwalk-full (†2.4.2) python3.12-binwalk (†2.4.2) python3.12-binwalk-full (†2.4.2) sasquatch (†4.4)

Nothing to be built.
```
I ran the build manually.
