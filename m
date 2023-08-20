From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ripgrep-all
Date: Sun, 20 Aug 2023 08:17:31 +0000
Message-ID: <250306.c1685221695@nixpkgs.nixlore.dev>
In-Reply-To: <250306@nixpkgs.nixlore.dev>
References: <250306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250306#issuecomment-1685221695
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updating ripgrep-all to the latest version should fix this, the release in nixpkgs is from 2020-05-19.

Upstream hasn't released a more recent version, fwiw. Probably best to cherry-pick the patch?
