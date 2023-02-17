From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage produces wrong system paths
Date: Fri, 17 Feb 2023 16:34:42 +0000
Message-ID: <102962.c1434888501@nixpkgs.nixlore.dev>
In-Reply-To: <102962@nixpkgs.nixlore.dev>
References: <102962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102962#issuecomment-1434888501
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know. Some applications don't like to be wrapped or installed into a link farm.
This seems like knowledge we could reify with modules; see my previous comment.
