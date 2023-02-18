From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use optionalString
Date: Sat, 18 Feb 2023 21:51:20 +0000
Message-ID: <214996.c1435776842@nixpkgs.nixlore.dev>
In-Reply-To: <214996@nixpkgs.nixlore.dev>
References: <214996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214996#issuecomment-1435776842
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not just undefined `lib` variable (like in the other file), but also using `not` instead of `!`.
