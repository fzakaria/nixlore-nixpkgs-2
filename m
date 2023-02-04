From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncdu fails to build on darwin
Date: Sat, 04 Feb 2023 22:51:30 +0000
Message-ID: <214545.c1416868650@nixpkgs.nixlore.dev>
In-Reply-To: <214545@nixpkgs.nixlore.dev>
References: <214545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214545#issuecomment-1416868650
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ncdu is no longer compatible with Zig 0.10, so WONTFIX until LLVM issues on Darwin are resolved.
