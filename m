From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ansible-lint crashes if ansible is present in the environment
Date: Tue, 25 Oct 2022 13:48:34 +0000
Message-ID: <197392.c1290592410@nixpkgs.nixlore.dev>
In-Reply-To: <197392@nixpkgs.nixlore.dev>
References: <197392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197392#issuecomment-1290592410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably because they use different ansible minor versions in the background. Probably both should be updated to the lastest version.
