From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.48.2
Date: Fri, 18 Dec 2020 18:00:44 +0000
Message-ID: <96368.c748233531@nixpkgs.nixlore.dev>
In-Reply-To: <96368@nixpkgs.nixlore.dev>
References: <96368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96368#issuecomment-748233531
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `lbry` causes the main app window to open, but an error dialog appears with 

> The daemon may have encountered an unexpected error, or another daeemon instance is already running.
> 
> For more information please visit:
> https://lbry.com/faq/startup-troubleshooting

However there isn't another instance running, I don't think.
