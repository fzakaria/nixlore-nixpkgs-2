From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudioServerWrapper: inherit meta from rstudio
Date: Thu, 08 Dec 2022 17:31:57 +0000
Message-ID: <205122.c1343063081@nixpkgs.nixlore.dev>
In-Reply-To: <205122@nixpkgs.nixlore.dev>
References: <205122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205122#issuecomment-1343063081
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the rocker image it's apparently rserver so we should probably  use that everywhere I will update the PR
`docker exec -it rocker/rstudio sh`
