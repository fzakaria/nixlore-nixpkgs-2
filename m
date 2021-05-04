From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin: 2.13.0 -> 2.14.1
Date: Tue, 04 May 2021 23:11:10 +0000
Message-ID: <102318.c832305781@nixpkgs.nixlore.dev>
In-Reply-To: <102318@nixpkgs.nixlore.dev>
References: <102318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102318#issuecomment-832305781
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stuck.  The update would break darwin build, and I don't have a good means of debugging that.  The only way I could think about was to only update on linux.

EDIT: I see the build got broken recently on darwin (in nixpkgs master), but that issue should be easy.
