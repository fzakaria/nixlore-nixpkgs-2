From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitcoin: broken on aarch64-darwin
Date: Fri, 23 Sep 2022 11:13:13 +0000
Message-ID: <179474.c1256082147@nixpkgs.nixlore.dev>
In-Reply-To: <179474@nixpkgs.nixlore.dev>
References: <179474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179474#issuecomment-1256082147
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the hardening feature was broken when building with gfortran. The issue has been fixed recently.
