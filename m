From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] Revert "fragments: init at 1.5"
Date: Sat, 02 Oct 2021 09:04:26 +0000
Message-ID: <140243.c932718881@nixpkgs.nixlore.dev>
In-Reply-To: <140243@nixpkgs.nixlore.dev>
References: <140243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140243#issuecomment-932718881
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'd revert those apparmor rules (also broke evaluation).  The rest can stay, I think.
