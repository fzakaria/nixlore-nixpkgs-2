From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-utils: Fix shebang not being patched
Date: Sat, 20 May 2023 10:34:50 +0000
Message-ID: <228881.c1555883299@nixpkgs.nixlore.dev>
In-Reply-To: <228881@nixpkgs.nixlore.dev>
References: <228881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228881#issuecomment-1555883299
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No point imo,

@Kranzes I'm not saying we should backport this fix per se, but there's definitely a good point in doing so. Multiple of my clients are still on `22.05` and even `21.11` so `22.11` will definitely be used for a while going forward.
