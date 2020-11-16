From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.genanki: 0.8.1 -> 0.9.0
Date: Mon, 16 Nov 2020 19:15:56 +0000
Message-ID: <103296.c728268492@nixpkgs.nixlore.dev>
In-Reply-To: <103296@nixpkgs.nixlore.dev>
References: <103296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103296#issuecomment-728268492
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto As far as tests disabled, could you add at least `pythonImportsCheck = [ "genanki" ];`?
