From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib: hash triggers after converting them to string in systemd-lib
Date: Sat, 06 May 2023 16:41:22 +0000
Message-ID: <230316.c1537178722@nixpkgs.nixlore.dev>
In-Reply-To: <230316@nixpkgs.nixlore.dev>
References: <230316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230316#issuecomment-1537178722
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is clever and certainly more functional. I don't know how I feel about losing the human-readability of `X-Restart-Triggers`, but I guess that's probably not important? Anyone else have thoughts on that?
