From: "shanesveller" <shanesveller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nushell: 0.65.0 -> 0.67.0
Date: Fri, 12 Aug 2022 22:25:44 +0000
Message-ID: <183712.c1213563481@nixpkgs.nixlore.dev>
In-Reply-To: <183712@nixpkgs.nixlore.dev>
References: <183712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183712#issuecomment-1213563481
X-GitHub-Login: shanesveller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a778cafada011ad62229d1987eb085d732fd6110 (at the time of writing) was introduced to resolve an Intel-Mac-only build failure around `libproc.h`/`bindgen`/`libproc` crate. I'm open to suggestions that are less wacky!
