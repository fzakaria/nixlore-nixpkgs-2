From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate to -fno-common
Date: Sun, 24 Jan 2021 10:27:51 +0000
Message-ID: <110571.r574915359@nixpkgs.nixlore.dev>
In-Reply-To: <110571@nixpkgs.nixlore.dev>
References: <110571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110571#pullrequestreview-574915359
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this would warrant a hydra job. Since this primarily affects linux, it could be a good task for spare x86_64-linux builders.
