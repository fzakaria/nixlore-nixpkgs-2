From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] graylog: 3.3.15 -> 3.3.16
Date: Tue, 21 Dec 2021 14:01:56 +0000
Message-ID: <151392.c998803718@nixpkgs.nixlore.dev>
In-Reply-To: <151392@nixpkgs.nixlore.dev>
References: <151392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151392#issuecomment-998803718
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't have a 21.05 system but `LOG_FILE=/tmp/test ./graylog/bin/graylogctl run` stopped when trying to load the config file which doesn't look too wrong. Also just a patch update.
