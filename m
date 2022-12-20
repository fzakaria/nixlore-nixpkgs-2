From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.10.8 pointer being freed was not allocated
Date: Tue, 20 Dec 2022 12:19:50 +0000
Message-ID: <202155.c1359278188@nixpkgs.nixlore.dev>
In-Reply-To: <202155@nixpkgs.nixlore.dev>
References: <202155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202155#issuecomment-1359278188
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that this is fixed in unstable now (the issue originally being reproducible by resizing the window a couple of times or moving the terminal emulator to another display and back).
