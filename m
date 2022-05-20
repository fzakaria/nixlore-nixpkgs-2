From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant with many (all) components fails
Date: Fri, 20 May 2022 09:11:10 +0000
Message-ID: <173662.c1132667273@nixpkgs.nixlore.dev>
In-Reply-To: <173662@nixpkgs.nixlore.dev>
References: <173662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173662#issuecomment-1132667273
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that we are hitting `ARG_MAX`.
