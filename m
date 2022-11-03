From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hip: fix cmake installation directories
Date: Thu, 03 Nov 2022 02:36:35 +0000
Message-ID: <197838.c1301578778@nixpkgs.nixlore.dev>
In-Reply-To: <197838@nixpkgs.nixlore.dev>
References: <197838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197838#issuecomment-1301578778
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is okay to merge again, as unfortunately ``BUILD_FILE_REORG_BACKWARD_COMPATIBILITY`` and some other things didn't quite work out.
I'll have the rest of the packages in #197885 reference this issue as to why we're defining manual install directories.
