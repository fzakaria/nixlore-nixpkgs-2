From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Mon, 15 Mar 2021 20:29:43 +0000
Message-ID: <116365.c799729754@nixpkgs.nixlore.dev>
In-Reply-To: <116365@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#issuecomment-799729754
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for working on this.

Regarding the process: I think it might be easier to update to the different betas one by one.That way its easier to maintain a good version and spot the source of an issue. I used to keep the commits separate as well, since they might be useful later when you want to use `git-bisect`. In the end whatever works for you is best of course.

> By the way, I would like to nominate @collares as a member of the Sage team if all of you @collares @timokau @7c6f434c agree, as @collares has tied up the loose ends on the 9.2 upgrade and worked actively on related packages during 21.05 development period.

I think it would be great if @collares wants to join.
