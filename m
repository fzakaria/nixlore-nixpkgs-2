From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: don't compress by ZSTD on 32-bit
Date: Sat, 03 Apr 2021 14:12:44 +0000
Message-ID: <118386.c812870801@nixpkgs.nixlore.dev>
In-Reply-To: <118386@nixpkgs.nixlore.dev>
References: <118386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118386#issuecomment-812870801
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I changed the code accordingly now.  EDIT: non-cross builds evaluate the same way as in the previous version of this PR.
