From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bookstack: Improve configuration handling and fix issues
Date: Sun, 16 Jan 2022 13:12:14 +0000
Message-ID: <154564.c1013873758@nixpkgs.nixlore.dev>
In-Reply-To: <154564@nixpkgs.nixlore.dev>
References: <154564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154564#issuecomment-1013873758
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have one question while we're at it: should we prefix `base64:` to the appkey by default? Then we could remove that line from documentation and it feels "cleaner".
