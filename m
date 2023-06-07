From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: discard string context for X-Restart-Triggers
Date: Wed, 07 Jun 2023 07:48:52 +0000
Message-ID: <236367.r1466901600@nixpkgs.nixlore.dev>
In-Reply-To: <236367@nixpkgs.nixlore.dev>
References: <236367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236367#pullrequestreview-1466901600
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm also no fan of that. Manually interacting with string contexts is hacky, we shouldnt.

What's the problem you're trying to solve here?
