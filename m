From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: resolve wrapper load-path at build time
Date: Fri, 19 Nov 2021 10:49:19 +0000
Message-ID: <141186.c973966904@nixpkgs.nixlore.dev>
In-Reply-To: <141186@nixpkgs.nixlore.dev>
References: <141186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141186#issuecomment-973966904
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying this PR. I got the subdirs.el file and Emacs started fine. My Emacs takes seconds to load so I'm not expecting any impact for me.

I'm wondering if the performance benefit is important enough to justify the maintenance cost of the new lines though.
