From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.9.10_=E2=86=92_2.9.12?=
Date: Thu, 13 May 2021 22:05:42 +0000
Message-ID: <122851.c840862324@nixpkgs.nixlore.dev>
In-Reply-To: <122851@nixpkgs.nixlore.dev>
References: <122851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122851#issuecomment-840862324
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With so little information available who knows how severe the security issues are.  By [this](https://blog.hartwork.org/posts/cve-2021-3541-parameter-laughs-fixed-in-libxml2-2-9-11/) I suspect it's just DoS via resource exhaustion by a malicious XML, which doesn't sound _that_ urgent to me.
