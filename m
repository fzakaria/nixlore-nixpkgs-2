From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: knot-resolver and others: error: cqueues not supported for interpreter lua
Date: Mon, 27 Mar 2023 20:19:21 +0000
Message-ID: <223437.c1485810928@nixpkgs.nixlore.dev>
In-Reply-To: <223437@nixpkgs.nixlore.dev>
References: <223437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223437#issuecomment-1485810928
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More precisely, it's evaluation-time failure already.  (`throw`)
