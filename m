From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: pass wrapper args only once
Date: Mon, 25 Sep 2023 09:03:27 +0000
Message-ID: <257136.c1733222871@nixpkgs.nixlore.dev>
In-Reply-To: <257136@nixpkgs.nixlore.dev>
References: <257136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257136#issuecomment-1733222871
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this means additional wrapperArgs wont be used when generating the manifest but that's probably fine.
