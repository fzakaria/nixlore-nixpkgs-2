From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig_210: remove
Date: Sat, 11 Jul 2020 14:34:04 +0000
Message-ID: <92919.c657072633@nixpkgs.nixlore.dev>
In-Reply-To: <92919@nixpkgs.nixlore.dev>
References: <92919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92919#issuecomment-657072633
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect that severity of 2.10 remaining is low (in the current way).  Just getting the config files from 2.10 shouldn't be vulnerable, and it seems very unlikely that someone opted in to use 2.10 in some other way.  Still, it would be nice to clean this up during that 2.13/2.14 update.
