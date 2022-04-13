From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-bin: 2.1.49 -> 2.1.51
Date: Wed, 13 Apr 2022 09:53:01 +0000
Message-ID: <168300.r940702587@nixpkgs.nixlore.dev>
In-Reply-To: <168300@nixpkgs.nixlore.dev>
References: <168300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168300#pullrequestreview-940702587
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 168300` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- anki-bin

Also works on x86_64-darwin (rosetta).
Upstream has an aarch64 build now. Adding that is not necessary for the scope of this PR IMHO but it wouldn't be out of place either.

Please add comments for your additions.

Could you also add `Fixes https://github.com/NixOS/nixpkgs/issues/167765` to the commit message?
