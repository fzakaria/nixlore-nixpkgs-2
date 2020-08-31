From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Emacs: Fix library_path substitution to not be a nested list for native compilation
Date: Mon, 31 Aug 2020 18:42:06 +0000
Message-ID: <94154.c683958652@nixpkgs.nixlore.dev>
In-Reply-To: <94154@nixpkgs.nixlore.dev>
References: <94154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94154#issuecomment-683958652
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is superseded by https://github.com/NixOS/nixpkgs/pull/94637 which uses the new driver-options instead of comp-async-env-modifier-form (should work across linux and macos)
