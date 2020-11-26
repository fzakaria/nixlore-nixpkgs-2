From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS CLI 2 not building from unstable
Date: Thu, 26 Nov 2020 08:55:34 +0000
Message-ID: <104991.c734164739@nixpkgs.nixlore.dev>
In-Reply-To: <104991@nixpkgs.nixlore.dev>
References: <104991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104991#issuecomment-734164739
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be fixed in master - the channel hasn't been bumped in a couple of days, so there's probably a commit that fixes it somewhere in there.

master is building awscli2 2.1.3
