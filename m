From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch: init at 1.3.6
Date: Thu, 01 Apr 2021 14:06:29 +0000
Message-ID: <117893.c811932792@nixpkgs.nixlore.dev>
In-Reply-To: <117893@nixpkgs.nixlore.dev>
References: <117893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117893#issuecomment-811932792
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now what I do is 'manually' run `sudo opensnitchd` and `opensnitch-ui`.

Of course we can/should add more infrastructure to make this more convenient, but it's a start ;)

(there might be some interesting work in #76897 that we could take into account, but I haven't looked into whether that is actually convenient yet)
