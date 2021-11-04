From: "brecert" <brecert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] textpieces: init at 2.3.3
Date: Thu, 04 Nov 2021 19:43:40 +0000
Message-ID: <144574.c961361808@nixpkgs.nixlore.dev>
In-Reply-To: <144574@nixpkgs.nixlore.dev>
References: <144574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144574#issuecomment-961361808
X-GitHub-Login: brecert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this really only run on Linux?

I'm not entirely sure.
I looked at other GTK4 apps in nixpkgs and many/most of them are limited to linux, and the build process requires wayland libraries as well which leads me believe it can only run on linux.
