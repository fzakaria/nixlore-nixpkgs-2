From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djent: init at 1.0
Date: Thu, 10 Aug 2023 20:32:32 +0000
Message-ID: <245719.r1572668647@nixpkgs.nixlore.dev>
In-Reply-To: <245719@nixpkgs.nixlore.dev>
References: <245719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245719#pullrequestreview-1572668647
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good. Please change `sha256` to `hash`.

Also doesn't cross compile to aarch64 just like https://github.com/NixOS/nixpkgs/pull/245757/files
