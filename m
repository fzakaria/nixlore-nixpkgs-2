From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "stdenv: label the ephemeral coreutils-stage4 package"
Date: Sun, 03 Jul 2022 06:40:49 +0000
Message-ID: <179961.c1173022672@nixpkgs.nixlore.dev>
In-Reply-To: <179961@nixpkgs.nixlore.dev>
References: <179961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179961#issuecomment-1173022672
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So yes, the two choices are `staging-next` ASAP or &ndash; as I suggested &ndash; deferring to the next staging-next iteration (e.g. merging to `staging`, no need to hurry with that), which would mean that master and channels would contain the in-between state for some time.
