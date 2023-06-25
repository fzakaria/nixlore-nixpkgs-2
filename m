From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: misc fixes
Date: Sun, 25 Jun 2023 01:40:18 +0000
Message-ID: <239622.c1605815143@nixpkgs.nixlore.dev>
In-Reply-To: <239622@nixpkgs.nixlore.dev>
References: <239622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239622#issuecomment-1605815143
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdarocha, 6c639e869c1fa420c707724eeba107a5017df0d2 is where roslyn started picking up the sdk dependency.  I guess that makes sense, so I'm comfortable with removing extended-deps now.
