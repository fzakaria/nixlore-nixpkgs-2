From: "dbirks" <dbirks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gping: 1.1 -> 0.1.6
Date: Sat, 14 Nov 2020 06:48:44 +0000
Message-ID: <103767.r530559324@nixpkgs.nixlore.dev>
In-Reply-To: <103767@nixpkgs.nixlore.dev>
References: <103767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103767#pullrequestreview-530559324
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the rewrite. I saw a post about it and wanted to give it a try. I can confirm it builds and runs nicely on NixOS:

![image](https://user-images.githubusercontent.com/7545665/99141646-57909e00-261b-11eb-9666-8bc71c12e75a.png)

And it looks like we're unblocked on the licensing issue as of [~5 min ago](https://github.com/orf/gping/commit/4f03d45a012fccd62f384a16c3ef0d3b3e954132) :slightly_smiling_face:

Reviewed-by: dbirks <dbirks@users.noreply.github.com>
