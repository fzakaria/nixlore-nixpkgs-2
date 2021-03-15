From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mindustry fails to start
Date: Mon, 15 Mar 2021 20:52:39 +0000
Message-ID: <109798.c799744097@nixpkgs.nixlore.dev>
In-Reply-To: <109798@nixpkgs.nixlore.dev>
References: <109798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109798#issuecomment-799744097
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you clear /tmp, change to a different working directory and try again? I noticed sometimes it seems to leave extracted assets or whatever and that can create issues on the next try.
