From: "sagar-chandarana" <sagar-chandarana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] forgejo: init at 1.18.0-rc1-1
Date: Wed, 26 Apr 2023 12:51:43 +0000
Message-ID: <206493.c1523368155@nixpkgs.nixlore.dev>
In-Reply-To: <206493@nixpkgs.nixlore.dev>
References: <206493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206493#issuecomment-1523368155
X-GitHub-Login: sagar-chandarana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree we should have a separate module for Forgejo as well, sorry I missed this had that functionality. For now you should be able to use `services.gitea.package = pkgs.forgeo`

Hello Adam, as of now in nixOS v22.11, package forgejo is missing. Should I be using another `system.stateVersion` for forgejo? I am new to nixOS. Thanks in advance.
