From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: add patch disallowing compressed signatures and certificates
Date: Thu, 07 Jul 2022 12:48:41 +0000
Message-ID: <180336.c1177560048@nixpkgs.nixlore.dev>
In-Reply-To: <180336@nixpkgs.nixlore.dev>
References: <180336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180336#issuecomment-1177560048
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @DemiMarie! Thx for posting about the recent issues with GnuPG on oss-sec.

Just CCing you on this issue as the patch seems to break tests in `gpgme`, in case you have any advice if https://github.com/NixOS/nixpkgs/commit/1fc760419dd067b0747f934957e901a40d1c4ce4 is reasonable.
