Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904438;
	b=GkHXX1WRsL8fKknIFVoPbktmt6ssfJv6nSwZwsV2r3lYuQkejSQjbeVvVT0S07v57rMY
	 W0YHRlL55HWHEb879Fg6Z/pe7nDq9W1v7/fNmqlEDcSKIJbVj0Lc+lXVin2mQHL7Ce2d7
	 y0Lm3ZixL8zkNI77Y3oGul/cQmTTaX8S9GU2n3yPOETt9s73VHVayU9cG795JGDtzZxcs
	 nKIuIECb18D/EX57j5Ek6YDaz6W76mERbODbtWrA+u4+giABBYx0JNrsVNq61EVrkgFr3
	 yqNiCx3RjGIOHBrAOUoXxHM18Z9M9ReyhVUm9foONNZq9ZH3o9N6LhhZEMU/LKJzqDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904438;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=eEneGzNZ7xQ53P13Ap+LXYbhHd538y6BqgM5FP4mybw=;
	b=nQ3jMq7BG4u7fonQKdVZ23T0BCdodoBWxDcn5DZ881535feXHw193Bx18e/aM7SaH0NF
	 pRqAEx73lEKLZtVWcGnpTyvKVnmuJADgpOo9AwIRwhu4qyrtRIoJCX/AJvToh4Exj9zLg
	 Vmgg/41WtuAvPcZIZxkO3BqqWl11kIIEWCCUNFFA4D3dWZY0AGKXolVxHV/vOqXGq6+IM
	 s7M6VU+kqIP41a6dfjt3n5HOAj2O8bhIWFj6vHqlWzoCbZLCtEMOPJZENRFC4C5p2UKWs
	 1RDRGa32qlNncEQ+r8FpIz4fKyn5CNh60ne64msVIh6P59czdiNzdsTD92M85FRxHuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjbM0NWK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DB9606A31A;
	Tue, 22 Dec 2026 01:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjbM0NWK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3D781F000D9;
	Tue, 22 Dec 2026 01:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904438;
	bh=eEneGzNZ7xQ53P13Ap+LXYbhHd538y6BqgM5FP4mybw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=QjbM0NWK6PguvJdgR0KtKfENmrEw8I7xDmWKFGB55AsR8gnEEYoscQvqISYryctMa
	 3bU8fZnPsSgPPzf6NJMfAWV/0sLOUuJ3hcODz/S3/aRve/ErV87MPtxINCQYIrp09+
	 8EA9QsqiRQBhkrcHQpgivur4Ik2rFa2cyhbqQC1Rk7rm0rhf06BsHaAgpAc6a7LI6+
	 jIiwxRuRc+XFKZYA1JDUxGC8yYA5MStqR3QcdwJ4h5nCWrHsi9dgNa3vQhL6NixdZG
	 zvqaF+jr2kv10SrkrDuIEpH3tPQe8D+bAspj/3ML5QcqS09Hs1NCSkT4XTD7spQfCj
	 PCwqm2FpX+Rlw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9CB83808236;
	Tue, 22 Dec 2026 01:53:57 +0000 (UTC)
Subject: Re: [GIT PULL] VFIO updates for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218160242.7ecf0b20@shazbot.org>
References: <20261218160242.7ecf0b20@shazbot.org>
X-PR-Tracked-List-Id: <kvm.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218160242.7ecf0b20@shazbot.org>
X-PR-Tracked-Remote: https://github.com/awilliam/linux-vfio.git tags/vfio-v7.5-rc1
X-PR-Tracked-Commit-Id: f920bde87fe6c62b993e72e9a1eeb4cff7cf4268
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 3518b395821529f647064c5e0ad33bb8d7732b71
Message-Id: <179790443660.532978.8568589752571227833.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 01:53:56 +0000
To: Alex Williamson <alex@shazbot.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, alex@shazbot.org, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 16:02:42 -0700:

> https://github.com/awilliam/linux-vfio.git tags/vfio-v7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/3518b395821529f647064c5e0ad33bb8d7732b71

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
