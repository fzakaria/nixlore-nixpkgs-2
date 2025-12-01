From: "jeslinmx" <jeslinmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password op commandline no longer works since desktop app integration was introduced
Date: Mon, 01 Dec 2025 07:50:30 +0000
Message-ID: <258139.c3595087785@nixpkgs.nixlore.dev>
In-Reply-To: <258139@nixpkgs.nixlore.dev>
References: <258139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258139#issuecomment-3595087785
X-GitHub-Login: jeslinmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling "Show 1Password Developer Experience" together with its subitem "Record and display activity" worked for me. I hope it works for you, although I wish for my sanity that it doesn't, because I've spent far too long troubleshooting this issue for it to have been caused by a seemingly unrelated toggle.

For the record, I am using the NixOS module, but not the `ozone-platform` workaround from @vinylen
