From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitRepo: Add import to ssl module to avoid runtime error
Date: Thu, 03 Jun 2021 11:46:16 +0000
Message-ID: <125373.c853807680@nixpkgs.nixlore.dev>
In-Reply-To: <125373@nixpkgs.nixlore.dev>
References: <125373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125373#issuecomment-853807680
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@otavio You are totally correct. I've fixed it in commit https://github.com/wizeman/nixpkgs/commit/90dfe330d4a6ef4c46fc64fb4cc31c1566f05126 and verified it to work correctly. Thanks!
