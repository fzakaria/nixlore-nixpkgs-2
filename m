From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutar: make reproducible by default
Date: Fri, 12 Jan 2024 21:29:30 +0000
Message-ID: <107251.c1889973029@nixpkgs.nixlore.dev>
In-Reply-To: <107251@nixpkgs.nixlore.dev>
References: <107251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107251#issuecomment-1889973029
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I restructured the PR to contain two commits:
- af1d3d3e76c0d77a38e282c41fd7223d0a78d590 containing the minimal change required to achieve reproducibility (goal of this PR)
- 1a574f9131c0626b676ea604b8ece3ecbb740c1c containing cosmetic refactors by @drupol
