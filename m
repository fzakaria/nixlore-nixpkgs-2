From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: disable more logging
Date: Sat, 22 May 2021 06:33:58 +0000
Message-ID: <123979.c846359817@nixpkgs.nixlore.dev>
In-Reply-To: <123979@nixpkgs.nixlore.dev>
References: <123979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123979#issuecomment-846359817
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a specific reason you want to do this? I assume upstream enables it by default to make debugging easier and if you encounter issues, you would need to recompile NM without this flag to debug.
