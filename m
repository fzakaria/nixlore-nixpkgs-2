From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancontrol: restart service after suspend
Date: Fri, 13 Jan 2023 09:54:40 +0000
Message-ID: <210417.c1381566877@nixpkgs.nixlore.dev>
In-Reply-To: <210417@nixpkgs.nixlore.dev>
References: <210417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210417#issuecomment-1381566877
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my fans recovered to their set speed after waking `systemctl suspend` with this change (so it didn't break my use case :)

![image](https://user-images.githubusercontent.com/30512529/212290676-3cb46ce1-e961-4e99-84d3-e069e4356e05.png)
