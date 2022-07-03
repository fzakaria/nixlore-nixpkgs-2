From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookstack: 21.12 -> 22.06.2
Date: Sun, 03 Jul 2022 02:40:06 +0000
Message-ID: <179679.c1172999810@nixpkgs.nixlore.dev>
In-Reply-To: <179679@nixpkgs.nixlore.dev>
References: <179679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179679#issuecomment-1172999810
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basic eval checks should also have caught this, but they don't appear to run for all PRs in recent times.

https://github.com/NixOS/nixpkgs/actions/workflows/basic-eval.yml
