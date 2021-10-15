From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.clock-override: add patch to support gnome 40
Date: Fri, 15 Oct 2021 15:31:36 +0000
Message-ID: <141507.c944395581@nixpkgs.nixlore.dev>
In-Reply-To: <141507@nixpkgs.nixlore.dev>
References: <141507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141507#issuecomment-944395581
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to [stuartlangridge/gnome-shell-clock-override#61](https://github.com/stuartlangridge/gnome-shell-clock-override/issues/61), it is still problematic.

I'm currently running this change as an overlay and haven't noticed any issue. But I agree it's a bad idea to merge this.

Is there a way to mark a package as critical, that it can cause issues?
