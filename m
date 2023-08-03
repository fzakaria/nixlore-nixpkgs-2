From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Don't symlink bin-directory but binaries instead to avoid breaking pkgs.symlinkJoin without error-message
Date: Thu, 03 Aug 2023 08:37:46 +0000
Message-ID: <246933.c1663535348@nixpkgs.nixlore.dev>
In-Reply-To: <246933@nixpkgs.nixlore.dev>
References: <246933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246933#issuecomment-1663535348
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Creating a symlink for the whole bin-directory overrides bin in `pkgs.symlinkJoin` without warning but unexpected issues from user-experience.

Sorry but I don't understand this?
