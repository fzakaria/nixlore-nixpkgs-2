From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cinc-auditor
Date: Tue, 18 Apr 2023 17:16:31 +0000
Message-ID: <226772.c1513532460@nixpkgs.nixlore.dev>
In-Reply-To: <226772@nixpkgs.nixlore.dev>
References: <226772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226772#issuecomment-1513532460
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source "https://packagecloud.io/cinc-project/stable" do
  gem "cinc-auditor-bin"
end

^ I think this is the right approach.
