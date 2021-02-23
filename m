From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fiblary3: init at 0.1.12
Date: Tue, 23 Feb 2021 22:21:07 +0000
Message-ID: <114049.r596850369@nixpkgs.nixlore.dev>
In-Reply-To: <114049@nixpkgs.nixlore.dev>
References: <114049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114049#pullrequestreview-596850369
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo contains [tests](https://github.com/pbalogh77/fiblary/tree/master/fiblary3/tests). If possible should those tests run during the build. 

If not, please add at least `pythonImportsCheck`. Thanks.
