From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{pure-python-adb,adb-shell,androidtv}: init
Date: Thu, 01 Oct 2020 13:54:13 +0000
Message-ID: <98452.c702152027@nixpkgs.nixlore.dev>
In-Reply-To: <98452@nixpkgs.nixlore.dev>
References: <98452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98452#issuecomment-702152027
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll make the changes to home-assistant in a followup PR. Home assistant needs a version bump anyway as `0.115.x` has been released.

I've taken care of the home-assistant update in #99217. You can regenerate the component-packages now and I'll rebase on top of that, or we do it the other way around. I don't mind.
