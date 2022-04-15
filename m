From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persistent-evdev: init at unstable-2022-01-14
Date: Fri, 15 Apr 2022 06:23:15 +0000
Message-ID: <163226.r943178991@nixpkgs.nixlore.dev>
In-Reply-To: <163226@nixpkgs.nixlore.dev>
References: <163226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163226#pullrequestreview-943178991
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does this service have to run as `root/root`, or are more restricted credentials sufficient (eg `persistent-evdev/input`? would be nice to lock this down as far as possible.
