From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [21.05] gitlab: 13.12.4 -> 14.0.5
Date: Thu, 08 Jul 2021 09:46:18 +0000
Message-ID: <128964.c876296599@nixpkgs.nixlore.dev>
In-Reply-To: <128964@nixpkgs.nixlore.dev>
References: <128964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128964#issuecomment-876296599
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmh - On a quick search, I didn't really find an awful lot of information on how to upgrade the PostgreSQL data state.

That's not really the fault of the GitLab module, but I'm somewhat hesitant to force users to upgrade that version mid-release, if there's not enough documentation to do so.
