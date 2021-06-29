From: "jazmit" <jazmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] pythonPackages.certifi: does not support python2
Date: Tue, 29 Jun 2021 09:50:39 +0000
Message-ID: <127563.c870449231@nixpkgs.nixlore.dev>
In-Reply-To: <127563@nixpkgs.nixlore.dev>
References: <127563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127563#issuecomment-870449231
X-GitHub-Login: jazmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming that I had the same problem on 21.05 and could work around by removing the nixops package from the system config
