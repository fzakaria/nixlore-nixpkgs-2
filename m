From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite-gtk-theme: init at unstable-2022-01-04
Date: Fri, 07 Jan 2022 15:15:42 +0000
Message-ID: <153497.r846706450@nixpkgs.nixlore.dev>
In-Reply-To: <153497@nixpkgs.nixlore.dev>
References: <153497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153497#pullrequestreview-846706450
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested:
- `nixpkgs-review pr 153497`
- Changing some parameters (for example, `wallpapers = true`) and building manually
- Inspect the files on the resulting derivation

Didn't actually test the themes, however LGTM.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
