From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.prometheus.exporters.ipmi: new module along with underlying ipmi_exporter package
Date: Thu, 01 Sep 2022 16:57:35 +0000
Message-ID: <188754.r1093756829@nixpkgs.nixlore.dev>
In-Reply-To: <188754@nixpkgs.nixlore.dev>
References: <188754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188754#pullrequestreview-1093756829
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you split your commit in two: one which adds a package and one which adds a module. This will also allow you to make the commit message a bit shorter.
