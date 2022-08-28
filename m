From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-sachet: init at 0.3.1
Date: Sun, 28 Aug 2022 18:16:11 +0000
Message-ID: <129753.c1229523462@nixpkgs.nixlore.dev>
In-Reply-To: <129753@nixpkgs.nixlore.dev>
References: <129753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129753#issuecomment-1229523462
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi, this seems to have introduced a new warning in the docs build:
```
trace: warning: literalExample is deprecated, use literalExpression instead, or use literalDocBook for a non-Nix description.
```
