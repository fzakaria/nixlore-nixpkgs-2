From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Fri, 10 Feb 2023 06:08:18 +0000
Message-ID: <181787.c1425237986@nixpkgs.nixlore.dev>
In-Reply-To: <181787@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#issuecomment-1425237986
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 181787` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- buck

  10 packages built:

- edencommon
- fb303
- fbthrift
- fizz
- folly
- python310Packages.pywatchman
- python311Packages.pywatchman
- rs-git-fsmonitor
- wangle
- watchman
