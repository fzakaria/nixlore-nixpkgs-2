From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.33-71 -> 2.33-78 (security)
Date: Tue, 25 Jan 2022 10:41:18 +0000
Message-ID: <156684.c1021048063@nixpkgs.nixlore.dev>
In-Reply-To: <156684@nixpkgs.nixlore.dev>
References: <156684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156684#issuecomment-1021048063
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I glanced at zdiff and built glibc on x86_64-linux here and on staging-21.11.  The changes are small, so we most likely don't need extensive checking before staging this update (in both branches).
