From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmtogeojson: init at 3.0.0-beta.4
Date: Sun, 16 Apr 2023 12:34:47 +0000
Message-ID: <157391.c1510361354@nixpkgs.nixlore.dev>
In-Reply-To: <157391@nixpkgs.nixlore.dev>
References: <157391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157391#issuecomment-1510361354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The preferred way to package nodejs programs is now to use `buildNpmPackage`, which is easier to use and does not rely on codegen.

Also this PR looks rather stale.
