From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: unstable-2022-08-01 -> 0.2.7
Date: Fri, 19 Aug 2022 13:54:31 +0000
Message-ID: <187245.c1220710720@nixpkgs.nixlore.dev>
In-Reply-To: <187245@nixpkgs.nixlore.dev>
References: <187245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187245#issuecomment-1220710720
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You're right, the script does install all combinations of themes and colors by default. In my opinion it's useful to be able to install only the themes one needs/wants.
> 
> If you think it's unnecessary, I'm happy to remove the feature.

I also think it is useful to be able to install only the desired theme variants, although it can default to all. This is interesting when one wants to reduce the size of the package or reduce the list of options when selecting themes.

I have this feature with many theme and icon packages I maintain.
