From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minidlna: 1.3.0 -> 1.3.1
Date: Sun, 06 Mar 2022 11:55:34 +0000
Message-ID: <162992.c1059948647@nixpkgs.nixlore.dev>
In-Reply-To: <162992@nixpkgs.nixlore.dev>
References: <162992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162992#issuecomment-1059948647
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The webserver replies just fine, it just answers with a 404, so the tests expects something which isn't there (anymore). Maybe we're now missing assets.
