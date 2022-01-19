From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isabelle: Prebuild HOL session
Date: Wed, 19 Jan 2022 15:09:29 +0000
Message-ID: <154272.c1016561979@nixpkgs.nixlore.dev>
In-Reply-To: <154272@nixpkgs.nixlore.dev>
References: <154272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154272#issuecomment-1016561979
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, there's been previous work on this, with some minor differences, e.g.: https://github.com/NixOS/nixpkgs/pull/115339/commits/9933d71ea52d7b92a623ee2c2317a5fbf3b00108, part of PR #115339.

But apart from the apparently unneeded `bash` dependency it LGTM.
