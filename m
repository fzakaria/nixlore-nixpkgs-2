From: "paweld2" <paweld2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request for gitlab-agent package
Date: Thu, 06 Oct 2022 13:45:44 +0000
Message-ID: <194754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194754
X-GitHub-Login: paweld2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**gitlab-agent**

The agentk/kas binaries for gitlab-kubernetes integration.

The version required must match the gitlab installation on nixpkgs. The current goal would be to have the tag 15.3.0. For that tag, the bazel version 5.2.0:
https://gitlab.com/gitlab-org/cluster-integration/gitlab-agent/-/blob/v15.3.0/.bazelversion

I am new to nixpkgs, but with some help I can try to prepare the package.

**Metadata**

* homepage URL: https://docs.gitlab.com/ee/user/clusters/agent/
* source URL: https://gitlab.com/gitlab-org/cluster-integration/gitlab-agent
* license: mit
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194754
