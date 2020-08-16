From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kresd: runtime fixes
Date: Sun, 16 Aug 2020 13:01:05 +0000
Message-ID: <95222.c674523927@nixpkgs.nixlore.dev>
In-Reply-To: <95222@nixpkgs.nixlore.dev>
References: <95222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95222#issuecomment-674523927
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think on NixOS the kresd service can abandon using tmpfiles in favor of these, though I can't really see any practical differences.
