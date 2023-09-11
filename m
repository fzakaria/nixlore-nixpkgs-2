From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] linux: fix hash for 6.5.2
Date: Mon, 11 Sep 2023 01:28:50 +0000
Message-ID: <254413.c1713021934@nixpkgs.nixlore.dev>
In-Reply-To: <254413@nixpkgs.nixlore.dev>
References: <254413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254413#issuecomment-1713021934
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm reverting this - #254360 was not merged to 23.05 which means you changed the hash for 6.5.1.
