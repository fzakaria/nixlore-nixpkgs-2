From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change `types.string` error to a warning instead
Date: Thu, 10 Aug 2023 17:39:52 +0000
Message-ID: <248278.c1673638618@nixpkgs.nixlore.dev>
In-Reply-To: <248278@nixpkgs.nixlore.dev>
References: <248278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248278#issuecomment-1673638618
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Michael-J-Ward It should at least be only a warning now, which [as @roberth showed](https://github.com/NixOS/nixpkgs/pull/248278#issuecomment-1672867960) can be turned into an error, then also supporting `--show-trace`

If you're having trouble with the backtrace, could you share it here?
