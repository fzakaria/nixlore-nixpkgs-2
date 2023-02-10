From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: fix packageOverrides ordering
Date: Fri, 10 Feb 2023 23:51:38 +0000
Message-ID: <182112.r1294279981@nixpkgs.nixlore.dev>
In-Reply-To: <182112@nixpkgs.nixlore.dev>
References: <182112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182112#pullrequestreview-1294279981
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reading through the documentation for `composeManyExtensions` this looks exactly like what we need.

Reviewed-by: mweinelt <mweinelt@users.noreply.github.com>
