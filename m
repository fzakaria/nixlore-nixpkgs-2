From: "anhdle14" <anhdle14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkov: init at 1.0.674
Date: Wed, 23 Dec 2020 05:15:55 +0000
Message-ID: <107028.c749937976@nixpkgs.nixlore.dev>
In-Reply-To: <107028@nixpkgs.nixlore.dev>
References: <107028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107028#issuecomment-749937976
X-GitHub-Login: anhdle14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I updated based on guideline. Only `dpath` I kept within `checkov/default.nix` because `dpath 2.0` will crash. Should I write `dpath/1.5.nix` fo it?
