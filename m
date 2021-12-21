From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] pure-ftpd: add patch for CVE-2021-40524
Date: Tue, 21 Dec 2021 14:54:46 +0000
Message-ID: <148711.c998844044@nixpkgs.nixlore.dev>
In-Reply-To: <148711@nixpkgs.nixlore.dev>
References: <148711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148711#issuecomment-998844044
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pure-ftpd --bin 4356 --anonymousonly` started but I got `421 Unable to set up secure anonymous FTP` when connecting which is probably unrelated as I didn't setup anything
