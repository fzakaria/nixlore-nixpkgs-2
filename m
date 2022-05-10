From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add "check cherry-picks" github action
Date: Tue, 10 May 2022 21:49:19 +0000
Message-ID: <172098.c1122913715@nixpkgs.nixlore.dev>
In-Reply-To: <172098@nixpkgs.nixlore.dev>
References: <172098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172098#issuecomment-1122913715
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated with a version that's just a thin wrapper around a separate shell script now. Example run https://github.com/risicle/nixpkgs/runs/6377944756?check_suite_focus=true

Not the most beautiful or friendly output when run as a shell script but people are welcome to refine it in the future. Output was mostly designed around the limitations of github actions.
