From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libffi: remove --disable-exec-static-tramp flag
Date: Tue, 03 Oct 2023 06:00:14 +0000
Message-ID: <257742.c1744261849@nixpkgs.nixlore.dev>
In-Reply-To: <257742@nixpkgs.nixlore.dev>
References: <257742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257742#issuecomment-1744261849
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It died somewhere during build of tests/aws-cpp-sdk(-core-tests) I think?  Anyway, I wouldn't worry about that; CI for PRs that target staging just isn't reliable.
