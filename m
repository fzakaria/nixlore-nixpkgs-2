From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.11] collectd: disable xen plugin after xen was marked as insecure.
Date: Sat, 05 Feb 2022 13:00:41 +0000
Message-ID: <157292.r873931856@nixpkgs.nixlore.dev>
In-Reply-To: <157292@nixpkgs.nixlore.dev>
References: <157292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157292#pullrequestreview-873931856
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please fix `nix-build ./nixos/tests/collectd.nix` on master first, then `git cherry-pick -x` the fixes.
