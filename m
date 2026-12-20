Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795224;
	b=mr7A+3jX0d2y+NeFHJILzZTm3wxO+0Zo7S6Wq0YCIwijrYBlz5wQSxWUpCYf5ArYBzlD
	 BBJ0BWX0dWqoh0D6LGuxeWV0fHfSvVTV5SSUByJh9U2S6jnHPZKwwO/Qz5DXl+LNKjQMm
	 oWpV+4UUknSJyGll5soSwZNtGoY/z7X6+ZwErkFGEM0Zv2OMJ7Gkkoih2pw0o9HYXENgx
	 MSVXVZjlPtx/tS7Iy1ll9Q3RGCuL3GML/R8jlkzQxPaqbMurhfsOO3JzA6yPddUwuTZwB
	 DzHcsgSL8Jx+uNRAQCCgsYfvTSrr/ukqZamIVbiGmDj3koE12OtR+Eg+RpI+EkjYK9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795224;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=STQEDFikPonvUacMScNGMlLnegN/uSk9uFMtrN5XvQI=;
	b=rdtVco5dQq3tTlVIQ3TlM/4zBHL+D6mWdhG8YKHtPvBnxUDFFwL8wIKmubSFD1hJP7qT
	 4klwnCPw/uOGyPQIYoSzDyok+Wumr7IOr72oDh2Pwfd5Kgakd1eQF2u7MmRQMUBo/U/wk
	 0i4gq5zED9YROPuWjWfW78rUzhtTZjevfCXOFvfQJii8OCbtL/uYTaRFkGEM0BP+y9ddb
	 2DaydJxkC3FNvUm1Ksh3L15EmUYlLY0fUe7ZBIoO1hvo3WGmCIukS/OOe3z0TK3Pe309Y
	 al2c40Aq3Aulp7DUdVVlKGvs9ji5+5Irmr75PAhQ+ETYTz17a/uO5hFe+ta+zt8o8Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igz765qg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E2D606A31A;
	Sun, 20 Dec 2026 19:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igz765qg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C7791F000D9;
	Sun, 20 Dec 2026 19:33:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797795224;
	bh=STQEDFikPonvUacMScNGMlLnegN/uSk9uFMtrN5XvQI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=igz765qgx5ZJzp6L0ePPK31VjuOOMbxD5IXVmfCsQs1lWnscj+LumothRXRZH7taw
	 s3ZUHET0Krh1KgclOwsSdM0o50Q4YmM0kuLIUtObkWW4ylTg+QBUL89Kok8zQWpm1X
	 qwxD36McVSltYApovEtTtaMSgV0LscK64HnYNWdEp2B4naWkk5YQFGddk2WTpL6FZL
	 jIRDP9adqLVG9H6tgnOv35SvKMcZqWsE6uJ5pDi5e9xn2NUwN3xY7DdjVqaiBwn1hl
	 WIa2A656M6CIyfb2vxuLQWPakJReFTLSbVbak0O4Ecr9VR54C/3tRd0jwK0RVjqbT2
	 brzyLQuCEkTgQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32CB03AA9A8E;
	Sun, 20 Dec 2026 19:33:44 +0000 (UTC)
Subject: Re: [GIT PULL] Yet more KVM changes for Linux 7.4 (or 7.5?)
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261219181712.588911-1-pbonzini@redhat.com>
References: <20261219181712.588911-1-pbonzini@redhat.com>
X-PR-Tracked-List-Id: <kvm.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261219181712.588911-1-pbonzini@redhat.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/virt/kvm/kvm.git tags/for-linus
X-PR-Tracked-Commit-Id: ea0a7cfb015be119b1ba9cf47ce30ca2509bbeb6
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 4d1b0bfbc07e76df05cafc0b4b6480a8051a0024
Message-Id: <179779522289.2919447.1412817920369942727.pr-tracker-bot@kernel.org>
Date: Sun, 20 Dec 2026 19:33:42 +0000
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: torvalds@linux-foundation.org, linux-kernel@vger.kernel.org, kvm@vger.kernel.org
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 19:17:12 +0100:

> https://git.kernel.org/pub/scm/virt/kvm/kvm.git tags/for-linus

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/4d1b0bfbc07e76df05cafc0b4b6480a8051a0024

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
