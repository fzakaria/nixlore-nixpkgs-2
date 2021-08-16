From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-git: fix strict eval
Date: Mon, 16 Aug 2021 03:07:49 +0000
Message-ID: <134281.c899181386@nixpkgs.nixlore.dev>
In-Reply-To: <134281@nixpkgs.nixlore.dev>
References: <134281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134281#issuecomment-899181386
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>libudev is an alias to udev

what do you want to say? are aliases not allowed anymore? why does the check have an error and nixpkgs-review not? why does this fix the issue?

udev is an alias to sysdemd btw

i will merge asap if i can verify that the change makes sense
