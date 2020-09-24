From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{pure-python-adb,adb-shell,androidtv}: init
Date: Thu, 24 Sep 2020 14:04:41 +0000
Message-ID: <98452.r495608449@nixpkgs.nixlore.dev>
In-Reply-To: <98452@nixpkgs.nixlore.dev>
References: <98452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98452#pullrequestreview-495608449
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The packages look pretty good, please disable `adb-shell` on py27 and regenerate the component packages for home-assistant.
