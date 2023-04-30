From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: Enable loongarch64-linux
Date: Sun, 30 Apr 2023 14:46:24 +0000
Message-ID: <229073.c1529041831@nixpkgs.nixlore.dev>
In-Reply-To: <229073@nixpkgs.nixlore.dev>
References: <229073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229073#issuecomment-1529041831
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A little bit weird, after update the config, the problems I face on my side seem to be gone --*that one which blas-3 no support loongarch arch*-- and haven't any kinds of error --*change into one relating to python setuptools and wheels*-- , thus i just past it away. (
`No module named '_sysconfigdata__linux_loongarch64-linux-gnu'`
