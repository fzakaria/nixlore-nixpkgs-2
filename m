From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] xrdp: 0.9.9 -> 0.9.21, xorgxrdp: 0.2.9 -> 0.9.19
Date: Mon, 23 Jan 2023 17:48:49 +0000
Message-ID: <212269.c1400741364@nixpkgs.nixlore.dev>
In-Reply-To: <212269@nixpkgs.nixlore.dev>
References: <212269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212269#issuecomment-1400741364
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in #209509, the package is currently marked as insecure on 22.11. This would unblock the package for users of the stable branch. A security update is listed as one of the criteria for backporting.
