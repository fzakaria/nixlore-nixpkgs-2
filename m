From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exportarr: switch category
Date: Tue, 06 Sep 2022 12:39:55 +0000
Message-ID: <189983.c1238095744@nixpkgs.nixlore.dev>
In-Reply-To: <189983@nixpkgs.nixlore.dev>
References: <189983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189983#issuecomment-1238095744
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you also be up to writing a small module to make this more usable and discoverable? Prometheus exporters use a common module base already, so you only need to come up with the customizations for the specific exporter.
