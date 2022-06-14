From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gopls fails due to `GOPROXY=off`
Date: Tue, 14 Jun 2022 11:27:44 +0000
Message-ID: <177632.c1155058454@nixpkgs.nixlore.dev>
In-Reply-To: <177632@nixpkgs.nixlore.dev>
References: <177632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177632#issuecomment-1155058454
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you post the output of go env and possibly that of `cat $(go env GOENV)`?
