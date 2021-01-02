From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual/gnome: clarify the glib setup hook
Date: Sat, 02 Jan 2021 17:16:44 +0000
Message-ID: <108218.c753502599@nixpkgs.nixlore.dev>
In-Reply-To: <108218@nixpkgs.nixlore.dev>
References: <108218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108218#issuecomment-753502599
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that the other setup hooks are not added automatically is true for all the setup hooks in the list and it is hinted by “It works in conjunction with other setup hooks that populate environment variables”. Previously, this statement with a colon directly preceded the list but it got less clear in https://github.com/NixOS/nixpkgs/commit/acfc45baccda8f16278793b9cdd8e6617f85960a#diff-f9526e8695d8507478b5271f99ff90e2a49a40ce1209615ad622223a0bce2289
