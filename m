From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guideline for adding patches
Date: Sun, 16 Jul 2023 05:49:37 +0000
Message-ID: <240141.c1636988391@nixpkgs.nixlore.dev>
In-Reply-To: <240141@nixpkgs.nixlore.dev>
References: <240141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240141#issuecomment-1636988391
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When does `fetchurl` to a GitHub .patch file change its hash (and why does it happen)? I saw a PR using fetchurl with a GitHub .patch URL and realized I didn't know why it was important to pick one over the other for this case.
