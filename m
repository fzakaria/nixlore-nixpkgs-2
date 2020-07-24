From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.03] element-{web,desktop}: backport version bump & rename
Date: Fri, 24 Jul 2020 15:36:57 +0000
Message-ID: <93773.c663599445@nixpkgs.nixlore.dev>
In-Reply-To: <93773@nixpkgs.nixlore.dev>
References: <93773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93773#issuecomment-663599445
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm right, `lib.warn` doesn't work in `aliases.nix`. Will fix this before merging.
