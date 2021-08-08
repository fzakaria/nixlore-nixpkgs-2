From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia driver build failure on 21.05
Date: Sun, 08 Aug 2021 12:25:33 +0000
Message-ID: <132840.c894790093@nixpkgs.nixlore.dev>
In-Reply-To: <132840@nixpkgs.nixlore.dev>
References: <132840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132840#issuecomment-894790093
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure should be fixed with #133036, though I guess we leave this open until we introduce some `meta.broken` logic?
