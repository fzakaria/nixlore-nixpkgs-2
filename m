From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Mon, 05 Jun 2023 10:09:40 +0000
Message-ID: <225513.c1576510861@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1576510861
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the expression and exposed the `augmentedRegistry` as an argument in b5a2822df168d03a654699fcd0fe9a4bcf6a1c96.

> I was curious about how to schedule the timer to update the General? Once a week?

I'm not aware of how such things are done for other ecosystems, or whether an automated solution is possible. A PR sounds great.
