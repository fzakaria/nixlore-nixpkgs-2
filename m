From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-container: fix `nixpkgs` container options being ignored
Date: Fri, 15 Jan 2021 10:02:36 +0000
Message-ID: <106767.r569120664@nixpkgs.nixlore.dev>
In-Reply-To: <106767@nixpkgs.nixlore.dev>
References: <106767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106767#pullrequestreview-569120664
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've looked at this more carefully: the option and assetion are working as intended and diff looks good to me. I don't have any more suggestions but I'm not an expert in this part of NixOS (containers + module system) so I'm not confident with merging the PR right away.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
