From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netdata: bring RFC42 to health configuration
Date: Tue, 07 Mar 2023 23:16:04 +0000
Message-ID: <220047.c1459013739@nixpkgs.nixlore.dev>
In-Reply-To: <220047@nixpkgs.nixlore.dev>
References: <220047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220047#issuecomment-1459013739
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin You have `every` twice in your configuration :innocent: 

As for splitting it into files, I'd rather not, because it's more code to maintain and there's no difference in operation.

If you want documentation for the current configuration, it's better to read the original files, no?
