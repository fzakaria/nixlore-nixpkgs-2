From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qtile: enable wayland backend
Date: Tue, 26 Oct 2021 07:03:43 +0000
Message-ID: <141866.c951622496@nixpkgs.nixlore.dev>
In-Reply-To: <141866@nixpkgs.nixlore.dev>
References: <141866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141866#issuecomment-951622496
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not easily, I'm afraid. The [patch](https://github.com/NixOS/nixpkgs/pull/141866.patch) doesn't apply cleanly to the stable branch, so you could fork nixpkgs, make a branch, apply the patch manually and then install from that branch.
