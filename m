From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcad: 3.27.1.3 -> 3.27.1.6
Date: Thu, 03 Feb 2022 14:36:15 +0000
Message-ID: <157110.c1029053084@nixpkgs.nixlore.dev>
In-Reply-To: <157110@nixpkgs.nixlore.dev>
References: <157110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157110#issuecomment-1029053084
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat this update was based on repology data, so we can report per project rules to them. They have a nice web interface for doing so. 

 The bot doesn't have a special way to handle this, but if a `passthru.updatrScript` is added, it will only try to update with that and that could have special rules.
