From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support
Date: Sun, 28 Aug 2022 15:58:02 +0000
Message-ID: <179823.c1229493378@nixpkgs.nixlore.dev>
In-Reply-To: <179823@nixpkgs.nixlore.dev>
References: <179823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179823#issuecomment-1229493378
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything that could be done to speed up merge of this PR? It's the only thing that keeps me from installing NixOS on my laptop, and I would be glad to help with anything

What needs to be done are:
1. Figure out the exact patches and changes needed
2. Make sure that they are actually secure
3. Create a NixOS VM test

@zhaofengli Do you mind further helping with this PR?
