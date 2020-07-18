From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libapparmor: Fix build with gnumake 4.3
Date: Sat, 18 Jul 2020 15:53:28 +0000
Message-ID: <93288.c660501782@nixpkgs.nixlore.dev>
In-Reply-To: <93288@nixpkgs.nixlore.dev>
References: <93288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93288#issuecomment-660501782
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hackily avoided the huge rebuild for now and reverted that hack on staging: 6f8b1aec39.
