From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharedown: 2.0.0 -> 2.0.0
Date: Thu, 30 Sep 2021 20:21:22 +0000
Message-ID: <140072.c931636433@nixpkgs.nixlore.dev>
In-Reply-To: <140072@nixpkgs.nixlore.dev>
References: <140072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140072#issuecomment-931636433
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I need to update the updateScript to fail when the version remains the same to avoid regenerating lockfiles with every r-ryantm round.
