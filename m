From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] gnugrep: 3.7 -> 3.11
Date: Fri, 28 Apr 2023 12:34:46 +0000
Message-ID: <228714.c1527499167@nixpkgs.nixlore.dev>
In-Reply-To: <228714@nixpkgs.nixlore.dev>
References: <228714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228714#issuecomment-1527499167
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do I need them in `persistent` as well?

**Edit**: I just added it as well because it made sense. Also switched from pcre to gnugrep.pcre2 to be more consistent
