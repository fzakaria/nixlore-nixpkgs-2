From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 1.10.2 -> 1.11.3
Date: Sun, 05 Feb 2023 19:15:24 +0000
Message-ID: <209591.c1418242366@nixpkgs.nixlore.dev>
In-Reply-To: <209591@nixpkgs.nixlore.dev>
References: <209591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209591#issuecomment-1418242366
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@e1mo I had to chase down this MR for 15 minutes, after finding #208261.

Do you think we should document the setup necessary to support the classifier? I think it needs both a configuration for the data, as well as a timer to trigger the training, am I correct?
