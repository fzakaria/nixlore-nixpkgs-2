From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raycast: init at 1.48.9
Date: Wed, 29 Mar 2023 01:36:07 +0000
Message-ID: <223495.c1487825292@nixpkgs.nixlore.dev>
In-Reply-To: <223495@nixpkgs.nixlore.dev>
References: <223495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223495#issuecomment-1487825292
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the suggestions!

> we should avoid having packages depend on user infrastructure like this

This is my first time encountering a unstable source, so I didn't realize this convention.

I changed the raycast source to a internet archive url but it is still based off of GitHub Action.

BTW, here's the Internet Archive link: https://archive.org/details/raycast
