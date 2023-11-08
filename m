From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringing-lib: init at 0-unstable-2024-05-31
Date: Wed, 08 Nov 2023 10:41:00 +0000
Message-ID: <210560.c1801598996@nixpkgs.nixlore.dev>
In-Reply-To: <210560@nixpkgs.nixlore.dev>
References: <210560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210560#issuecomment-1801598996
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied suggested fixes, rebased & moved to `by-name`, switched from `rec` to `finalAttrs` pattern, updated package version and set `doCheck = true`.
