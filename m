From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add LTS version of GnuPG and update libgcrypt to latest LTS version
Date: Sat, 01 Apr 2023 20:59:56 +0000
Message-ID: <215109.r1367934560@nixpkgs.nixlore.dev>
In-Reply-To: <215109@nixpkgs.nixlore.dev>
References: <215109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215109#pullrequestreview-1367934560
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should rename the files in both `gnupg/` and in `libgcrypt/` as `default.nix` and `lts.nix`?

Besides that, looks good to me and I approve and encourage the changes, especially the cleanup commits (libgcrypt update & patch cleanup).
