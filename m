From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recapp: init at 1.1.1
Date: Tue, 04 May 2021 13:45:13 +0000
Message-ID: <121182.c831953855@nixpkgs.nixlore.dev>
In-Reply-To: <121182@nixpkgs.nixlore.dev>
References: <121182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121182#issuecomment-831953855
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's doubly-wrapped, please fix that (disable the automatic gapps wrapping hook & add its arguments to the python wrapper's flags list instead iirc)
