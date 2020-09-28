From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime-music: 0.11.0 -> 0.11.7
Date: Mon, 28 Sep 2020 02:08:17 +0000
Message-ID: <93970.c699730345@nixpkgs.nixlore.dev>
In-Reply-To: <93970@nixpkgs.nixlore.dev>
References: <93970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93970#issuecomment-699730345
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@albakham thanks for maintaining this! You are correct that it is not required to put the files in `/usr/share`. No patch should be necessary since it will look in the directory of the root of the package first.

(Also, feel free to ping me on any questions you have with packaging Sublime Music.)
