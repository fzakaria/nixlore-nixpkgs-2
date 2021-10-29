From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcher: 1.5.122 -> 1.6.0
Date: Fri, 29 Oct 2021 13:38:29 +0000
Message-ID: <143647.c954752032@nixpkgs.nixlore.dev>
In-Reply-To: <143647@nixpkgs.nixlore.dev>
References: <143647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143647#issuecomment-954752032
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 143647` run on i686-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- etcher

crashes with SIGSEGV on x86_64-linux, not sure if it is a new problem since it has a hash mismatch on master
