From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Switch to lucid as the default toolkit
Date: Sat, 03 Sep 2022 07:01:38 +0000
Message-ID: <189543.c1236063386@nixpkgs.nixlore.dev>
In-Reply-To: <189543@nixpkgs.nixlore.dev>
References: <189543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189543#issuecomment-1236063386
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because of long standing bugs and stability issues & an
> uncollaborative upstream there has been talk on the emacs-devel
> mailing list to switch the default toolkit to
> Lucid (https://lists.gnu.org/archive/html/emacs-devel/2022-08/msg00752.html).
> The GTK build also has issues with Xinput2, something that both we and
> upstream want to enable by default in Emacs 29.

Has they already made this decision? I haven't read through all those mails but most of what I read was not about lucid. So isn't it premature a bit? (as of myself I wouldn't want to invest in a gui library that will never support wayland so I will definitely continue using gtk)
