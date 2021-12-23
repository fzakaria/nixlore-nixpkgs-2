From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Thu, 23 Dec 2021 23:03:01 +0000
Message-ID: <95831.c1000555918@nixpkgs.nixlore.dev>
In-Reply-To: <95831@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#issuecomment-1000555918
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, the running R process is owned by user `rstudio-server` instead of the intended user.
