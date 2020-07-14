From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: Fix build flags
Date: Tue, 14 Jul 2020 22:00:02 +0000
Message-ID: <93128.r448496724@nixpkgs.nixlore.dev>
In-Reply-To: <93128@nixpkgs.nixlore.dev>
References: <93128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93128#pullrequestreview-448496724
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Tested with `tokei`, which also exhibited problems (https://github.com/NixOS/nixpkgs/pull/91298#issuecomment-647869253) -- now it shows yaml serialization in `tokei --help`!

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
