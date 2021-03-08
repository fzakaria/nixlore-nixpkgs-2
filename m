From: "reedrw" <reedrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shticker-book-unwritten: init at 1.0.3
Date: Mon, 08 Mar 2021 15:00:31 +0000
Message-ID: <115422.c792813045@nixpkgs.nixlore.dev>
In-Reply-To: <115422@nixpkgs.nixlore.dev>
References: <115422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115422#issuecomment-792813045
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This program downloads a Linux x86-64 game binary on its initial run, which I couldn't get to work in my testing without using `steam-run`. Is wrapping the program with steam-run in the postInstall like this fine?
