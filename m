From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] tsm-client: 8.1.13.3 -> 8.1.14.0
Date: Sun, 01 May 2022 08:09:37 +0000
Message-ID: <166357.c1114165934@nixpkgs.nixlore.dev>
In-Reply-To: <166357@nixpkgs.nixlore.dev>
References: <166357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166357#issuecomment-1114165934
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if there is anything I could do to help this getting merged.  This has been tested for NixOS 21.11 when I formulated the original pull request #163847.  To be sure, I just checked again, by merging the branch with current `nixos-21.11` (a318a09a96a38382fe61a7f85d03ea6e25c46c56).  Connecting to a TSM-server and uploading files for backup works without issues.  So I recommend this pull request to be merged.
