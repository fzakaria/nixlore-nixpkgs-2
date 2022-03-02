From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DelayArchitect: init at unstable-2022-01-16
Date: Wed, 02 Mar 2022 15:03:55 +0000
Message-ID: <162426.c1057033018@nixpkgs.nixlore.dev>
In-Reply-To: <162426@nixpkgs.nixlore.dev>
References: <162426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162426#issuecomment-1057033018
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon All `unstable-$DATE` versioned packages follow the [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date format (with `yyyy-MM-dd` being _way_ more popular than `yyyyMMdd`). I would suggest you change the date format to match the others and to not have a date ambiguity.
