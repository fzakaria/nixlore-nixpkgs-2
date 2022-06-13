From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: Drop python3Minimal
Date: Mon, 13 Jun 2022 17:36:55 +0000
Message-ID: <177541.c1154197939@nixpkgs.nixlore.dev>
In-Reply-To: <177541@nixpkgs.nixlore.dev>
References: <177541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177541#issuecomment-1154197939
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also a bit confused about the hash thing... as "infinite recursion" hints at eval-time cycle, and hashes shouldn't matter for that AFAIK.
