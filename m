From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: expand the steaming pile of unsandboxable tests
Date: Sun, 12 Feb 2023 19:49:46 +0000
Message-ID: <211896.c1427117017@nixpkgs.nixlore.dev>
In-Reply-To: <211896@nixpkgs.nixlore.dev>
References: <211896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211896#issuecomment-1427117017
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funnily enough, this has nothing to do with flakiness. *It's a kernel bug!*

See https://utcc.utoronto.ca/~cks/space/blog/linux/KernelBindBugIn6016 (thanks vcunat for pointing this out).
