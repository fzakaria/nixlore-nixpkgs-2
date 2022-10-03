From: "YisuiDenghua" <YisuiDenghua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl-bin: init at 3.5.3.227
Date: Mon, 03 Oct 2022 06:45:57 +0000
Message-ID: <193920.c1265003822@nixpkgs.nixlore.dev>
In-Reply-To: <193920@nixpkgs.nixlore.dev>
References: <193920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193920#issuecomment-1265003822
X-GitHub-Login: YisuiDenghua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the problem is still.
> 
> Did you run from the command line after installing it or from the desktop item? IIUC the desktop item isn't necessarily reloaded.

Finally I fixed by using wrapGAppsHook.
