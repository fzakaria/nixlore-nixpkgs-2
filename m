From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: enable security hardening flags
Date: Sat, 23 Jan 2021 07:09:59 +0000
Message-ID: <104091.c765880919@nixpkgs.nixlore.dev>
In-Reply-To: <104091@nixpkgs.nixlore.dev>
References: <104091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104091#issuecomment-765880919
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this. Go and Rust should be unaffected by this because they use cc only for linking, right? Another big elephant in the room: Does jdk still work?
