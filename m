From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check: fix compilation on cross-compiled musl
Date: Fri, 13 Oct 2023 19:00:24 +0000
Message-ID: <260675.c1762046264@nixpkgs.nixlore.dev>
In-Reply-To: <260675@nixpkgs.nixlore.dev>
References: <260675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260675#issuecomment-1762046264
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this with x86_64-unknown-linux-gnu -> aarch64-unknown-linux-musl earlier, so maybe the issue only occurs when cross-compiling to musl
