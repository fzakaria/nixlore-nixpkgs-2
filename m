From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: add patch for CVE-2022-3970
Date: Tue, 22 Nov 2022 21:38:34 +0000
Message-ID: <202118.r1190804446@nixpkgs.nixlore.dev>
In-Reply-To: <202118@nixpkgs.nixlore.dev>
References: <202118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202118#pullrequestreview-1190804446
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I verified that this is the right patch via https://gitlab.com/libtiff/libtiff/-/merge_requests/410. I rebuilt my x86_64 NixOS 22.11 machines with PR applied and didn't see issues.

Reviewed-by: ivan <ivan@users.noreply.github.com>
