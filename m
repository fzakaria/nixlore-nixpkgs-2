From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourceHanPackages: add variable fonts
Date: Thu, 05 Oct 2023 13:42:44 +0000
Message-ID: <259047.r1659901920@nixpkgs.nixlore.dev>
In-Reply-To: <259047@nixpkgs.nixlore.dev>
References: <259047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259047#pullrequestreview-1659901920
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The fonts themselves work well, but the package name (`pname`) and `version` are missing. Could you add them, as in `makeSuperOTC` or other font packages?
