From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: remove ? null from inputs, format, cleanups
Date: Wed, 10 Nov 2021 08:19:05 +0000
Message-ID: <144120.c964884345@nixpkgs.nixlore.dev>
In-Reply-To: <144120@nixpkgs.nixlore.dev>
References: <144120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144120#issuecomment-964884345
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to have broken `pidgin-with-plugins` with non-empty plugin list. Possible fix: https://github.com/NixOS/nixpkgs/pull/145321
