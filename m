From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Use Git 2.35.x to avoid bug in 2.36.1
Date: Wed, 15 Jun 2022 16:18:29 +0000
Message-ID: <177776.c1156673945@nixpkgs.nixlore.dev>
In-Reply-To: <177776@nixpkgs.nixlore.dev>
References: <177776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177776#issuecomment-1156673945
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this actually seems to be a bug in Git, not an incompatibility: https://gitlab.com/gitlab-org/gitlab/-/issues/360783#note_992870101.
