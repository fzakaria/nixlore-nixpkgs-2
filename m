From: "puppe" <puppe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: download NLTK data
Date: Thu, 01 Jun 2023 08:17:50 +0000
Message-ID: <215750.c1571579828@nixpkgs.nixlore.dev>
In-Reply-To: <215750@nixpkgs.nixlore.dev>
References: <215750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215750#issuecomment-1571579828
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this happen everytime? What happens when you do `systemctl start paperless-download-nltk-data.service`? What happens when you do `dig raw.githubusercontent.com` or `nslookup raw.githubusercontent.com`?
