From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{sudo,-rs}: revert sudo-rs, make own module
Date: Mon, 25 Sep 2023 17:05:11 +0000
Message-ID: <256491.c1734145367@nixpkgs.nixlore.dev>
In-Reply-To: <256491@nixpkgs.nixlore.dev>
References: <256491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256491#issuecomment-1734145367
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It has been brought to me that this PR caused issues again because it prevents evaluation of NixOS systems.

From correlating the line numbers, I think the evaluation you linked is from a nixpkgs version before this was merged. Could you double check?
