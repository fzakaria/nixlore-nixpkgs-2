From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: fix build on darwin
Date: Fri, 14 Oct 2022 16:25:02 +0000
Message-ID: <195998.c1279215932@nixpkgs.nixlore.dev>
In-Reply-To: <195998@nixpkgs.nixlore.dev>
References: <195998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195998#issuecomment-1279215932
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is the same issue: now switching to `-D_DARWIN_C_SOURCE`.
