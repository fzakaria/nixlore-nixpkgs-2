From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncpp: enable static and USING_SECURE_MEMORY
Date: Mon, 11 Apr 2022 09:10:49 +0000
Message-ID: <166415.r937695766@nixpkgs.nixlore.dev>
In-Reply-To: <166415@nixpkgs.nixlore.dev>
References: <166415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166415#pullrequestreview-937695766
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- no real change in the default, non-static case (`-D` were reordered; not meaningful)
 - pkgsStatic case fixed

Reviewed-by: roberth <roberth@users.noreply.github.com>
