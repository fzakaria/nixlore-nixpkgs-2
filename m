From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Fri, 23 Jan 2026 20:00:56 +0000
Message-ID: <225601.c3792136900@nixpkgs.nixlore.dev>
In-Reply-To: <225601@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#issuecomment-3792136900
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I'm a bit worried about making a breaking change after all this time, since there were patchups to the old i2pd module in meantime, while this PR was in disarray, notably by @jaredmontoya and @kurnevsky . If they could review/comment/react before this PR is merged, it would be the best.

Briefly checked - seems to be fine, my changes shouldn't be needed with freeform config.
