From: "DenzoNL" <DenzoNL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/overseerr: init at 1.32.5
Date: Sat, 30 Dec 2023 14:58:31 +0000
Message-ID: <232915.c1872543533@nixpkgs.nixlore.dev>
In-Reply-To: <232915@nixpkgs.nixlore.dev>
References: <232915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232915#issuecomment-1872543533
X-GitHub-Login: DenzoNL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 thanks for the review!
@SamirHafez thanks for bumping this up!

To be honest, I just copied the `jellyseer` package and changed everything to overseerr and confirmed that it works, which isn't strange since jellyseer is fairly recent work. As I no longer have need for the package myself, I don't really want to set myself up to be a maintainer.

If there is anyone who wants to take over this PR for me, please do so, otherwise I'd rather close it :)
