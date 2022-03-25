From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Fri, 25 Mar 2022 15:02:42 +0000
Message-ID: <152113.c1079117068@nixpkgs.nixlore.dev>
In-Reply-To: <152113@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#issuecomment-1079117068
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Trying this with a Ryzen 7 4800H (a laptop processor with integrated graphics) gives me this message on startup:
> 
> ![image](https://user-images.githubusercontent.com/13721712/158078598-a5c02cd6-8675-4df9-a02a-3411d2ddfdd5.png)
> 
> I think this is kind of expected because my laptop does not have a "real" GPU?

Hi, I've the same behavior with i7-4710MQ with integrated graphics. I thought that Resolve need a GPU but I found some videos of laptop that have a similar configuration with Windows where Davinci work. Let's continue to investigate :)
