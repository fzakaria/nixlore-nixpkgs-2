From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: 31.0.2 -> 31.0.3
Date: Sun, 24 Oct 2021 19:00:51 +0000
Message-ID: <142771.r787543228@nixpkgs.nixlore.dev>
In-Reply-To: <142771@nixpkgs.nixlore.dev>
References: <142771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142771#pullrequestreview-787543228
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It looks like Google removed all of `aftltool` related files from `avb` repository. There is nothing we can do to keep the tool. Again `aftltool` is not a common thing.


Tested `adb`. Lgtm

Reviewed-by: musfay <musfay@users.noreply.github.com>
