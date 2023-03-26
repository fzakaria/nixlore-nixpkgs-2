From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ventoy: rename from ventoy-bin, fix formatting
Date: Sun, 26 Mar 2023 18:56:05 +0000
Message-ID: <223273.c1484186590@nixpkgs.nixlore.dev>
In-Reply-To: <223273@nixpkgs.nixlore.dev>
References: <223273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223273#issuecomment-1484186590
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason to keep the `-bin` is because it can be [built from source](https://github.com/ventoy/Ventoy/blob/master/DOC/BuildVentoyFromSource.txt), and there is some hope it can be Nixpkg'd.
