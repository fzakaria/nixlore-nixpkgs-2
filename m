From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] xfce.xfce4-vala-panel-appmenu-plugin: 0.7.3.0 -> 0.7.3.2
Date: Sun, 09 Aug 2020 11:51:46 +0000
Message-ID: <94903.c671042459@nixpkgs.nixlore.dev>
In-Reply-To: <94903@nixpkgs.nixlore.dev>
References: <94903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94903#issuecomment-671042459
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm sorry, I don't know. But it seems like they're talking about cmake-vala when searching around, maybe that needs to be 
@jD91mZM2 
included in the build somehow? [their gitlab-ci.yml](https://github.com/rilian-la-te/vala-panel-appmenu/blob/ca3dfe4d46d2e58cbc5b0be35875c5e337f2e6c3/.gitlab-ci.yml#L18-L25)

It sounds like I should make a separate package called cmake-vala. Will look into that.
