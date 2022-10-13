From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatty: unbreak by migrating to libsoup3
Date: Thu, 13 Oct 2022 23:33:52 +0000
Message-ID: <195872.c1278284857@nixpkgs.nixlore.dev>
In-Reply-To: <195872@nixpkgs.nixlore.dev>
References: <195872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195872#issuecomment-1278284857
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way we can safely patch chatty to unbreak it?

I don't know, maybe we patch what [fedora](https://src.fedoraproject.org/rpms/chatty/c/d141265c646c36a412d614097161918f7dbc5488?branch=rawhide) patches? :thinking: (Btw the debian package is currently [broken](https://qa.debian.org/excuses.php?package=chatty))
