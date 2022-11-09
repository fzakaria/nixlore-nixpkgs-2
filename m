From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File roller can't unzip rar files correctly
Date: Wed, 09 Nov 2022 15:28:48 +0000
Message-ID: <166241.c1308935921@nixpkgs.nixlore.dev>
In-Reply-To: <166241@nixpkgs.nixlore.dev>
References: <166241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166241#issuecomment-1308935921
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Iibarchive has two different functions for getting data out of archive and only one of them contained the bug.
