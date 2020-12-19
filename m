From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fontconfig: Add CoreFoundation to buildInputs
Date: Sat, 19 Dec 2020 17:32:30 +0000
Message-ID: <98379.c748502154@nixpkgs.nixlore.dev>
In-Reply-To: <98379@nixpkgs.nixlore.dev>
References: <98379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98379#issuecomment-748502154
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this will trigger a massive rebuild on Darwin, this should be targeted on `staging` branch, right @jtojnar ?
(Not sure what the policy is for darwin)
