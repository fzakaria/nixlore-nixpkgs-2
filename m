From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: init at 3.71.16
Date: Tue, 29 Aug 2023 07:40:31 +0000
Message-ID: <241992.r1599717390@nixpkgs.nixlore.dev>
In-Reply-To: <241992@nixpkgs.nixlore.dev>
References: <241992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241992#pullrequestreview-1599717390
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello,

I just give a last review and made a minor comment.

Could also pass this file through `nixpkgs-fmt`?
```
nix run nixpkgs#nixpkgs-fmt -- <path-to-the-file>
```
