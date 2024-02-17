From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging requests: libgconf-2-4
Date: Sat, 17 Feb 2024 08:45:46 +0000
Message-ID: <219829.c1949904295@nixpkgs.nixlore.dev>
In-Reply-To: <219829@nixpkgs.nixlore.dev>
References: <219829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219829#issuecomment-1949904295
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New applications should no longer use gconf. If someone needs an application that depends on libgconf, they can add this library when adding that application.
