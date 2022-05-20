From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add gsettings-desktop-schemas to FHS env
Date: Fri, 20 May 2022 22:14:14 +0000
Message-ID: <173811.c1133426840@nixpkgs.nixlore.dev>
In-Reply-To: <173811@nixpkgs.nixlore.dev>
References: <173811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173811#issuecomment-1133426840
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've taken the export statement from another package that uses a fhs and sets up the schemas manually. It works but I'm not sure of this is correct for a multiarch installation.
