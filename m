From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duf: Add darwin supoort
Date: Sun, 20 Dec 2020 18:04:57 +0000
Message-ID: <107271.c748640562@nixpkgs.nixlore.dev>
In-Reply-To: <107271@nixpkgs.nixlore.dev>
References: <107271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107271#issuecomment-748640562
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Since (according to the README) it also supports BSDs, can you just set it to `platforms.unix`?
Also have you tested that it builds and works properly on a darwin machine?
