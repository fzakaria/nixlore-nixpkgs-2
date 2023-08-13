From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: do not output date when --no-translator is set
Date: Sun, 13 Aug 2023 06:46:36 +0000
Message-ID: <245885.r1575693783@nixpkgs.nixlore.dev>
In-Reply-To: <245885@nixpkgs.nixlore.dev>
References: <245885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245885#pullrequestreview-1575693783
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change would also help debugging https://github.com/NixOS/nixpkgs/pull/248747 where build parallelism occasionally causes problems.

Reviewed-by: trofi <trofi@users.noreply.github.com>
