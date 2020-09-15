From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Qt 5.15.0
Date: Tue, 15 Sep 2020 01:08:09 +0000
Message-ID: <97242.c692399442@nixpkgs.nixlore.dev>
In-Reply-To: <97242@nixpkgs.nixlore.dev>
References: <97242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97242#issuecomment-692399442
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Everyone who wants more up-to-date versions of these applications with Qt 5.15 can pull them from unstable.

There are some issues pulling packages from unstable to a stable channel, and as such I usually can't reliably tell someone to "pull from unstable" because we can't really predict how things are going to interact perfectly. 

> However, anything that gets built with Qt 5.15 will not be themed in the default environment!

Perhaps this is what https://github.com/NixOS/nixpkgs/issues/98009 is about
