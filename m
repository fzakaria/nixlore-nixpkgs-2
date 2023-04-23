From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: memory leak when building: cargo-geiger
Date: Sun, 23 Apr 2023 22:33:22 +0000
Message-ID: <227644.c1519183682@nixpkgs.nixlore.dev>
In-Reply-To: <227644@nixpkgs.nixlore.dev>
References: <227644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227644#issuecomment-1519183682
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah thats it. Im guessing it will work fine but building the normal project with no networking causes the issue.
