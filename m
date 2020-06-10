From: "mcbeth" <mcbeth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setzer: init at 0.2.8
Date: Wed, 10 Jun 2020 15:18:01 +0000
Message-ID: <90047.c642078149@nixpkgs.nixlore.dev>
In-Reply-To: <90047@nixpkgs.nixlore.dev>
References: <90047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90047#issuecomment-642078149
X-GitHub-Login: mcbeth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on a weird frankenstein environment still, but when I check out this branch and build, everything I tried seems to work, except GTK throws a bunch of warnings about being unable to load SVG icons, which makes many of the features difficult to decode (the sidebar and the build button are two examples):
![image](https://user-images.githubusercontent.com/683809/84285833-f284c980-ab0b-11ea-81fc-56ae3dd6e57e.png)
