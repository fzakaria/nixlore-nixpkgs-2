From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: Don't use GitHub API for PR diff.
Date: Tue, 30 Nov 2021 00:39:12 +0000
Message-ID: <147625.c982169331@nixpkgs.nixlore.dev>
In-Reply-To: <147625@nixpkgs.nixlore.dev>
References: <147625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147625#issuecomment-982169331
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting in https://github.com/NixOS/nixpkgs/pull/147959.

Causing errors: 
https://github.com/NixOS/nixpkgs/runs/4360925051?check_suite_focus=true
https://github.com/NixOS/nixpkgs/runs/4360946550?check_suite_focus=true
https://github.com/NixOS/nixpkgs/runs/4360965902?check_suite_focus=true
https://github.com/NixOS/nixpkgs/runs/4360989140?check_suite_focus=true
