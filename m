From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Always restart gitlab.service
Date: Fri, 26 Mar 2021 14:07:38 +0000
Message-ID: <117261.c808248462@nixpkgs.nixlore.dev>
In-Reply-To: <117261@nixpkgs.nixlore.dev>
References: <117261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117261#issuecomment-808248462
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to upstream the change you mentioned can't be the culprit, since it only changes a wrapper script that we don't use.
