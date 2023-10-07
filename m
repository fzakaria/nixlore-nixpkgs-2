From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Kernel updates for 2023-10-07
Date: Sat, 07 Oct 2023 22:41:23 +0000
Message-ID: <259451.c1751845870@nixpkgs.nixlore.dev>
In-Reply-To: <259451@nixpkgs.nixlore.dev>
References: <259451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259451#issuecomment-1751845870
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and booted into 6.5.6-hardened1

Regarding https://github.com/NixOS/nixpkgs/pull/254723, sure can merge both together though I don't want to self merge this PR #259451, specially without a review/approve. :C

On the other hand 6.5.6 does seem to fix nvme issues (other that those addressed by the rptx revert / patch in NixOS) so if there isn't any opposition I could merge both by end of day in Americas/Mexico_City timezone.
