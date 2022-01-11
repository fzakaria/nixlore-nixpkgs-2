From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: fix eval with aarch64-, but not x86_64-darwin supported
Date: Tue, 11 Jan 2022 23:21:55 +0000
Message-ID: <154506.r849829020@nixpkgs.nixlore.dev>
In-Reply-To: <154506@nixpkgs.nixlore.dev>
References: <154506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154506#pullrequestreview-849829020
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not familiar with release.nix but this LGTM.
It's intentional for there not to be an aarch64 counterpart for things like `darwin-tested` right?
