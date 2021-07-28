From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-esr segfaults when playing media
Date: Wed, 28 Jul 2021 18:38:48 +0000
Message-ID: <121408.c888533392@nixpkgs.nixlore.dev>
In-Reply-To: <121408@nixpkgs.nixlore.dev>
References: <121408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121408#issuecomment-888533392
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that was not the issue. In May, when this PR was made, Rust was not using LLVM 12 yet.
