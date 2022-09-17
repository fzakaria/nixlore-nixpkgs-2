From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitMinimal reproducibly fails t3910-macos-precompose.sh on ZFS with formD normalization
Date: Sat, 17 Sep 2022 02:01:03 +0000
Message-ID: <185882.c1249975673@nixpkgs.nixlore.dev>
In-Reply-To: <185882@nixpkgs.nixlore.dev>
References: <185882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185882#issuecomment-1249975673
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Detailed logs on the two test failures. This could be related to `formD` normalization in ZFS.

https://gist.github.com/mweinelt/88f2637a7d3e94d0805d894ec9bbe4fb
