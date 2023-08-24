From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mmcv: 2.0.0 -> 2.0.1
Date: Thu, 24 Aug 2023 12:14:29 +0000
Message-ID: <245309.c1691564223@nixpkgs.nixlore.dev>
In-Reply-To: <245309@nixpkgs.nixlore.dev>
References: <245309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245309#issuecomment-1691564223
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this will not build now, as there is a protobuf version collision.  and missing buildinputs.
