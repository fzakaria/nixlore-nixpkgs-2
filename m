From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.70.0 -> 1.71.0
Date: Thu, 13 Jul 2023 21:08:39 +0000
Message-ID: <243283.c1634923003@nixpkgs.nixlore.dev>
In-Reply-To: <243283@nixpkgs.nixlore.dev>
References: <243283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243283#issuecomment-1634923003
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tjni thanks for the pointers! this should work on aarch64-darwin now, though I still haven't figured out how to make the boostrap binary run on x86_64-linux, it is a little confusing because I didn't run into this issue with fenix which has had 1.70.0 for a while now
