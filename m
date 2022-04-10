From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/basic-eval.yml: only run if manually triggered
Date: Sun, 10 Apr 2022 10:25:19 +0000
Message-ID: <166772.c1094239325@nixpkgs.nixlore.dev>
In-Reply-To: <166772@nixpkgs.nixlore.dev>
References: <166772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166772#issuecomment-1094239325
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot that workflows can't modify other workflows so the backport action doesn't work.
