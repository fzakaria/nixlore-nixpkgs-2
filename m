From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msmtp: need ping from inetutils on darwin
Date: Mon, 28 Nov 2022 06:06:59 +0000
Message-ID: <202277.c1328587208@nixpkgs.nixlore.dev>
In-Reply-To: <202277@nixpkgs.nixlore.dev>
References: <202277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202277#issuecomment-1328587208
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry you had a rough weekend. I wish you'd dropped by the issue for help earlier--it was linked at the end of the error message you quoted two days ago.

I managed to pull something together tonight to get you unblocked. I've cut a release and opened a PR for the update. For reference, this is what you'll need to take advantage of it once the update is in: https://github.com/abathur/nixpkgs/commit/44fb86b7e0480400b6657f7c15959f28fec372fc

@dbaynard I'd like to circle back with you in private about the rant, though I'll also follow up to address a bit of this in public for later travellers.
