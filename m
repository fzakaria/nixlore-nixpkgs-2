From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-drawio-filter: init at 1.0
Date: Thu, 13 Jan 2022 09:50:07 +0000
Message-ID: <154785.c1011969538@nixpkgs.nixlore.dev>
In-Reply-To: <154785@nixpkgs.nixlore.dev>
References: <154785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154785#issuecomment-1011969538
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth i wrapped drawio into xvfb etc. so the python script does not know about this any longer, and i also added a test.
