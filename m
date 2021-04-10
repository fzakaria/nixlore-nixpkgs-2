From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: prevent SSE2 instructions in i686 output
Date: Sat, 10 Apr 2021 14:43:56 +0000
Message-ID: <118917.c817147363@nixpkgs.nixlore.dev>
In-Reply-To: <118917@nixpkgs.nixlore.dev>
References: <118917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118917#issuecomment-817147363
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing this on effected hardware, I could not confirm it fixes the issue. So I am changing it to a draft until I find a solution that I can confirm workin.
