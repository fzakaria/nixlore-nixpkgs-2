From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-esr segfaults when playing media
Date: Sat, 01 May 2021 16:46:55 +0000
Message-ID: <121408.c830660195@nixpkgs.nixlore.dev>
In-Reply-To: <121408@nixpkgs.nixlore.dev>
References: <121408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121408#issuecomment-830660195
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report! I can confirm #121290 causes this and I'll revert it.
