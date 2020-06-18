From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: trousers-0.3.14: 1 advisory [7.8]
Date: Thu, 18 Jun 2020 17:07:15 +0000
Message-ID: <91028.c646180803@nixpkgs.nixlore.dev>
In-Reply-To: <91028@nixpkgs.nixlore.dev>
References: <91028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91028#issuecomment-646180803
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the problem is just in some RPM upgrade scripts (which we obviously don't use): https://bugzilla.suse.com/show_bug.cgi?id=1157651
