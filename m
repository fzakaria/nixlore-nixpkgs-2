From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Added out-of-date package reports to github templates
Date: Thu, 22 Oct 2020 03:24:29 +0000
Message-ID: <100482.c714196789@nixpkgs.nixlore.dev>
In-Reply-To: <100482@nixpkgs.nixlore.dev>
References: <100482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100482#issuecomment-714196789
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Narice @wamserma 
@r-ryantm is my bot that makes PRs against nixpkgs based on information from Github releases, Repology, and Pypi. It tries to update lots of things but it doesn't always succeed. You can look at the logs at https://r.ryantm.com/log/ to see why it is failing to update things. The code for the bot is at https://github.com/ryantm/nixpkgs-update
