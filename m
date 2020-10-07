From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Wed, 07 Oct 2020 10:54:01 +0000
Message-ID: <93457.c704857001@nixpkgs.nixlore.dev>
In-Reply-To: <93457@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#issuecomment-704857001
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was reverted in 420f89ceb26 due to very hard evaluation problems (see cross-linked info).  I expect it's a task for someone of you to prepare a fixed version of this and file a new PR.
