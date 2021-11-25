From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Channels advancing ahead of cache availability
Date: Thu, 25 Nov 2021 02:28:44 +0000
Message-ID: <147320.c978759163@nixpkgs.nixlore.dev>
In-Reply-To: <147320@nixpkgs.nixlore.dev>
References: <147320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147320#issuecomment-978759163
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My pretty big apologies here, re-examining the log, I have to be suspicious of something else. It seems like maybe there's just the gap around jobs being canceled and the job being treated as success.

I'm going to close this and not re-open it without more conclusive logs. I shouldn't have been doing so many things at once.
