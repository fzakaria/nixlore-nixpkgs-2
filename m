From: "hnry" <hnry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium based browsers segfault under video playback
Date: Tue, 01 Aug 2023 21:18:13 +0000
Message-ID: <246605.c1661113338@nixpkgs.nixlore.dev>
In-Reply-To: <246605@nixpkgs.nixlore.dev>
References: <246605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246605#issuecomment-1661113338
X-GitHub-Login: hnry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went back to 23.05, same behavior. 
I tried Google Chrome flatpak `flatpak install flathub com.google.Chrome`, it doesn't have this problem.

I am convinced now (given flatpak works, and Arch system works) it's something to do with the nixpkgs in question.
