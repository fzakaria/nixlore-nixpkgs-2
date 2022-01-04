From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Tue, 04 Jan 2022 00:09:29 +0000
Message-ID: <153364.c1004439292@nixpkgs.nixlore.dev>
In-Reply-To: <153364@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#issuecomment-1004439292
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That produces correct wrapper, even without the extra `gappsWrapperArgs`.
> 
> I still see
> 
> > Icon 'tool-move' not present in theme Adwaita
> 
> but that is because the icon should come from the app.
> 
> You might need to install the files in `Pinta.Resources/` in the source.

Finally it is working. Thanks @jtojnar, and sorry for bothering you.

![2022-01-03_21-08-43-screenshot](https://user-images.githubusercontent.com/844343/147993490-53f93f66-5431-4573-ba84-abcca2afa49a.png)
