From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 3.0.2 -> 3.2.1
Date: Wed, 12 Aug 2020 07:56:44 +0000
Message-ID: <95240.r465675795@nixpkgs.nixlore.dev>
In-Reply-To: <95240@nixpkgs.nixlore.dev>
References: <95240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95240#pullrequestreview-465675795
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs fine.

Result of `nixpkgs-review pr 95240` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- darktable

Did database migration work well for you? After the migration, I didn't see any photos in darktable. After re-adding a folder it seems to import things correctly (with star ratings and all).

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
