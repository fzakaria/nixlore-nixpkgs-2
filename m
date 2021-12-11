From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syslog.target is deprecated
Date: Sat, 11 Dec 2021 03:31:00 +0000
Message-ID: <149721.c991434158@nixpkgs.nixlore.dev>
In-Reply-To: <149721@nixpkgs.nixlore.dev>
References: <149721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149721#issuecomment-991434158
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i did some digging
@madjar seems to have authored the syslog.target lines in cloud-init and maintains the package
@sbruder and @infinisil seem to have co-authored the syslog.target line in invidious and they maintain the package
@matejc seems to have authored the syslog.target lines in connman and maintains the package
@cstrahan seems to have authored the syslog.target line in mbpfan and maintains the package
@erdnaxe seems to have authored the syslog.target line in nitter and maintains the package
@spacefrogg seems to have authored the syslog.target line in openafsServer and maintains the package
@bachp seems to have authored the syslog.target line in glusterfs
@mbrgm seems to have authored the syslog.target lines in keepalived (which has no listed maintainer, do you use it?)
@Sohalt seems to have authored the syslog lines in spacenavd and maintains the package
