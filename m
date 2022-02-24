From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor: 3.0.3 -> 3.0.4
Date: Thu, 24 Feb 2022 01:49:33 +0000
Message-ID: <160070.c1049413190@nixpkgs.nixlore.dev>
In-Reply-To: <160070@nixpkgs.nixlore.dev>
References: <160070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160070#issuecomment-1049413190
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted this just before I had to go AFK for a bit.

I know master is fine as I checked the same jobs you listed. But I can see that it got merged into staging-next by the action.

I don't know if it is going to be evaled and start building on staging-next before the next merge by the action?

May need to do a merge manually to avoid the new rebuilds on staging-next?
