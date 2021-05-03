From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ulauncher throws an error on launch
Date: Mon, 03 May 2021 03:56:38 +0000
Message-ID: <119350.c831006305@nixpkgs.nixlore.dev>
In-Reply-To: <119350@nixpkgs.nixlore.dev>
References: <119350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119350#issuecomment-831006305
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright guys, the real solution here is to just use rofi. 

With a little work you can make it look pretty good and with a little extra work one could easily make it look similar to ulauncher. Here is my config https://www.github.com/gytis-ivaskevicius/nixfiles/tree/master/overlays%2Fg-rofi

I tried to fix this issue up but it seemed to work for maintainers thus it was the end of that story
