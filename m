From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gocd-server, gocd-agent: 19.3.0-8959 -> 21.2.0-12498
Date: Sat, 14 Aug 2021 11:00:51 +0000
Message-ID: <133901.r730085701@nixpkgs.nixlore.dev>
In-Reply-To: <133901@nixpkgs.nixlore.dev>
References: <133901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133901#pullrequestreview-730085701
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Congratulations on your first PR, thanks for sticking with it! :)

Hashes match [upstream](https://www.gocd.org/download/#zip), `gocd-agent` and `gocd-server` build successfully here, module not tested.

I'm not sure about putting java into the service path, added a few questions about that.
