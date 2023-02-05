From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: 2021.2 -> 2022.3.0
Date: Sun, 05 Feb 2023 18:15:54 +0000
Message-ID: <214574.c1418205716@nixpkgs.nixlore.dev>
In-Reply-To: <214574@nixpkgs.nixlore.dev>
References: <214574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214574#issuecomment-1418205716
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seeing hash mismatches between different machines and ofborg, likely due to `leaveDotGit`. Retrying a build without it.

Works fine w/o `leaveDotGit`.
