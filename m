From: "ahdyt" <ahdyt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Tue, 20 Apr 2021 05:07:28 +0000
Message-ID: <91218.c822976679@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-822976679
X-GitHub-Login: ahdyt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ahdyt thanks! It's close to what I described, and I just checked: indeed, no need to restart services manually. The issue though is that it's clearly very user-unfriendly because I need to know the store path, which will be changing after every update.

Just create a script package like what d4g done previously in above comment
