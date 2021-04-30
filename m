From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-agent: use the fixed lsb-release instead of workarounds
Date: Fri, 30 Apr 2021 18:03:03 +0000
Message-ID: <120938.c830267106@nixpkgs.nixlore.dev>
In-Reply-To: <120938@nixpkgs.nixlore.dev>
References: <120938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120938#issuecomment-830267106
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am closing this. It seems that both megasync and ssm-agent have issues when distribution lsb-release is being used.
