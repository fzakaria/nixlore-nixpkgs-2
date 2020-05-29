From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Metrics job failure blocks nixpkgs-unstable
Date: Fri, 29 May 2020 08:50:18 +0000
Message-ID: <89152.c635855508@nixpkgs.nixlore.dev>
In-Reply-To: <89152@nixpkgs.nixlore.dev>
References: <89152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89152#issuecomment-635855508
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if there's some error like this (as well), but in the past few days I suspected that the job is starting to hit RAM limit.  (When I started the box, it was OK with 4G RAM, now it has 6G for a long time.)
