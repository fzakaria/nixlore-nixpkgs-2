From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pin actions to a full length commit SHA
Date: Sun, 03 Oct 2021 00:00:19 +0000
Message-ID: <140301.c932836157@nixpkgs.nixlore.dev>
In-Reply-To: <140301@nixpkgs.nixlore.dev>
References: <140301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140301#issuecomment-932836157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How many updates will cause this? If we blindly merge all dependabot updates we gain nothing than more work for us. Also I think at least for GitHubs own actions we don't want to pin them to get important updates they might do on their side to reflect API changes etc.
