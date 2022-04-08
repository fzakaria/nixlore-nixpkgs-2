From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: fix compiler detection
Date: Fri, 08 Apr 2022 04:33:21 +0000
Message-ID: <167808.c1092432548@nixpkgs.nixlore.dev>
In-Reply-To: <167808@nixpkgs.nixlore.dev>
References: <167808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167808#issuecomment-1092432548
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe patch it conditionally for now and prepare another PR to apply the patch unconditionally (e.g.  #146572 and #146726)?
