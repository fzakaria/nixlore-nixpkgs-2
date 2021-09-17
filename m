From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] treewide: move gfortran to nativeBuildInputs
Date: Fri, 17 Sep 2021 08:56:44 +0000
Message-ID: <136571.c921628227@nixpkgs.nixlore.dev>
In-Reply-To: <136571@nixpkgs.nixlore.dev>
References: <136571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136571#issuecomment-921628227
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin I did not save it. It was quick'n dirty, something along these lines, `git diff |  grep <path/to/file> |  sed 's/.../.../'`, creating a git commands: `git commit -m "...: move gfortran to nativeBuildInputs" <path/to/file>`
