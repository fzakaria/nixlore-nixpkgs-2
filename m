From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: gross hack for staging-next to fix scipy **revert this when merging staging-next to staging**
Date: Sat, 08 Apr 2023 19:24:50 +0000
Message-ID: <225273.c1500960880@nixpkgs.nixlore.dev>
In-Reply-To: <225273@nixpkgs.nixlore.dev>
References: <225273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225273#issuecomment-1500960880
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we won't need this more complex temporary hack (i.e. do this smaller amount of rebuilds).  So far I'm not aware of any package needing it.
