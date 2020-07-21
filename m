From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noisetorch: init at 0.5.1-beta
Date: Tue, 21 Jul 2020 08:58:58 +0000
Message-ID: <93480.c661729866@nixpkgs.nixlore.dev>
In-Reply-To: <93480@nixpkgs.nixlore.dev>
References: <93480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93480#issuecomment-661729866
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed some more cleanups:

- One commit per new derivation, with a message that follows the contribution guidelines.
- `name` -> `pname`
- Format with `nixpkgs-fmt`.

Let's see if ofborg is happy.
