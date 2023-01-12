From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add llvm packages 15
Date: Thu, 12 Jan 2023 19:48:31 +0000
Message-ID: <209536.c1380923753@nixpkgs.nixlore.dev>
In-Reply-To: <209536@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536#issuecomment-1380923753
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this patch on Linux with Zig (a tool which uses libllvm and libclang), and it seemed to work well. (#210324)
