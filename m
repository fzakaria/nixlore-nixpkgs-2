From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonInterpreters.pypy39_prebuilt: add darwin support
Date: Sun, 08 Jan 2023 00:54:02 +0000
Message-ID: <209598.r1239719010@nixpkgs.nixlore.dev>
In-Reply-To: <209598@nixpkgs.nixlore.dev>
References: <209598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209598#pullrequestreview-1239719010
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you backport those changes to `pypy27_prebuilt`? Probably with it we can enable tests in `darwin`.

Edit: just saw https://github.com/NixOS/nixpkgs/pull/209597.
