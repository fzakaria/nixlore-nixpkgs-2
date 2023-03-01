From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: add ark as a file archiver
Date: Wed, 01 Mar 2023 14:31:30 +0000
Message-ID: <209821.c1450247770@nixpkgs.nixlore.dev>
In-Reply-To: <209821@nixpkgs.nixlore.dev>
References: <209821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209821#issuecomment-1450247770
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fully agree on making it optional, in fact I'd personally like to disable dolphin too, so I submitted a PR for that: https://github.com/NixOS/nixpkgs/pull/218994

From what I can tell, making things optional costs next to nothing, while adding to the non-optional package list makes the plasma module less flexible
