From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.11] marksman: init at 2022-12-28
Date: Wed, 11 Jan 2023 08:26:33 +0000
Message-ID: <209836.c1378392524@nixpkgs.nixlore.dev>
In-Reply-To: <209836@nixpkgs.nixlore.dev>
References: <209836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209836#issuecomment-1378392524
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to be sure, I checked `release-22.11` and `nixos-22.11` branches. Both have `testVersion` available. After cherry-picking of this commit, it evaluates successfully. So I don't know what's the problem in your case. It should work.
