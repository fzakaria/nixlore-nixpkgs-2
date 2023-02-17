From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] embree, openimagedenoise: Fix build failure due to TBB split
Date: Fri, 17 Feb 2023 18:59:57 +0000
Message-ID: <216844.c1435104887@nixpkgs.nixlore.dev>
In-Reply-To: <216844@nixpkgs.nixlore.dev>
References: <216844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216844#issuecomment-1435104887
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sadly `FindX` such as `FindTBB.cmake` are a common thing in the cmake world
