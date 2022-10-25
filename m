From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lf: fix panic error on systems where user is not in /etc/passwd
Date: Tue, 25 Oct 2022 15:00:59 +0000
Message-ID: <196614.c1290704016@nixpkgs.nixlore.dev>
In-Reply-To: <196614@nixpkgs.nixlore.dev>
References: <196614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196614#issuecomment-1290704016
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I now apply the fix only when not using darwin. Tell me if this works for you :)
