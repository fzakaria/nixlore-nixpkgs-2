From: "portothree" <portothree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Sun, 19 Nov 2023 13:58:34 +0000
Message-ID: <221628.c1817863770@nixpkgs.nixlore.dev>
In-Reply-To: <221628@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#issuecomment-1817863770
X-GitHub-Login: portothree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > I have tried to usw this one, but the intune server did not recognize the operating system as NixOS. It just said Linux.
> > > 
> > > 
> > > That's on Microsoft's end, server side there's only a generic concept of Linux. So we can't tell it NixOS
> > 
> > 
> > But it works? Last I attempted anything the portal refused to allow anything except for Ubuntu.
> 
> Yup, I’m using it every day. There is an option in the portal to restrict to specific versions of Ubuntu. That I’ve deliberately not tried to get around. So if that’s set it won’t work

Same, works for me as well. Can we get this merged? 🙏
