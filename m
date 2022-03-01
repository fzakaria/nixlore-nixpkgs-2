From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian and electron_13
Date: Tue, 01 Mar 2022 18:46:46 +0000
Message-ID: <162402.c1055747386@nixpkgs.nixlore.dev>
In-Reply-To: <162402@nixpkgs.nixlore.dev>
References: <162402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162402#issuecomment-1055747386
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found a thing. When i override to electron_14 it raises this error
![image](https://user-images.githubusercontent.com/15693688/156229754-29fee2fe-2165-4522-8343-98f145b900cb.png)

It seems they removed this support on electron core and added as a plugin (`@electron/remote`)
