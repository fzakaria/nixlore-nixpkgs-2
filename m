From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solc: init at 0.8.11
Date: Thu, 01 Sep 2022 01:47:05 +0000
Message-ID: <188987.c1233636442@nixpkgs.nixlore.dev>
In-Reply-To: <188987@nixpkgs.nixlore.dev>
References: <188987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188987#issuecomment-1233636442
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I'm fine with having both 0.8.11 and 0.8.13. I'm just thinking that whether this is intended behavior or not, it should be documented (ideally with a bugreport in https://github.com/move-language/move) somewhere in #188655 so people who looked at these code know why we have multiple version of solc and when can we drop old versions)
