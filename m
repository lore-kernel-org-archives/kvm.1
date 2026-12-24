Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074391;
	b=npNi+oCSHI6k9IQpW7HEsCZqeYJPXaBw3gUdywIqIq7zAH8h735BBDMIOATwy2r4rZCo
	 kxxRwO5gq8Biyu3y1TqvarLyZybcHENCVUCdTy/f385pUMYFhEyR/QEe/upMb0frenOCo
	 VDwtAAZs4cxpJC7G/Hi5JeIHJmbpG7jWEvbOTjEB+aae+B0bYfqkftPInt26JJivDol2J
	 Ufo0W6DSSeXchYexhhE1cYaLG0QFiYhZ3iWxS6oa2DvL7skpJypkGmKYglqKkYo38tG27
	 +xNRKR3R5ikQ+Com2d+Sp8nH73/5bkfgXs/zjM7BeacK+diaUw2GlBqv7RdeXo9Xvgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074391;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=CffWVpBpJnMoft6oE/eslfOFl12FXSaGzrTAdTl+hBw=;
	b=vw0k2sk7bIIDHmQQDAE0yBziohGBdP3JqGzL1l5aGA1/fuRgTy63pThBC8Osw6myxvmh
	 4vLKSun3fHoaoKYnIC79t1gAD0BHL4twI88M1YMDSJpdw1Mrskah4P6eyG5Frhr/DCSVp
	 T/ob/GCoZOhVowrg3o7/8jVR2xQWJG2fLKxMfJgc01PKvZnmD5c/YVtsiuyN5NI4HZDKO
	 Umemc5UoU1a0sEsyAsV0DmiDxb6kK43puMBZRdTlFDWwzBaB61npYzwsZnie0vkGps2Cf
	 EwWzIb9yfAfoQr2K5ICtEstRpH2mShazNeZ2xKr/57BCnesHjJn9hpDqTvYR3VU6eQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zx7MByME;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D62606A31F;
	Thu, 24 Dec 2026 01:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zx7MByME
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B64B71F000D9;
	Thu, 24 Dec 2026 01:06:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074391;
	bh=CffWVpBpJnMoft6oE/eslfOFl12FXSaGzrTAdTl+hBw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Zx7MByMEy+bAVGTU7fb6QRGJU0goJlUz9k2yqQco9OyF6gwuWsEBeUpHN0DrnZCoJ
	 P6hwHJOrEj/fZ+FnAVX3YZ8y1yCKf7+0/KjWRDBLb3YyJUCmoEQURuLniD2zEOGhOq
	 q2s6PYRGWllkxsw4RDAUVV/Puf6x4r9rPYcMSh8f3YAaF1/W1XeL2mYIaZyx47gKQd
	 AgJW19Ql3/Zkw6gGcCsGMWjeLpHZAvr2S8k6MUv0D4cJziHmHkP8+V5NxuzBNmsW4w
	 vsRrKov7bxzfgwIWBsVSicsB7efiSBFkceT0cRMr3f36GXY4iRaPN+cr31jLP/P4TD
	 jnF+0zDdzcGTg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACCDB3808236;
	Thu, 24 Dec 2026 01:06:31 +0000 (UTC)
Subject: Re: [GIT PULL] KVM changes for Linux 7.5 merge window
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261223190723.560259-1-pbonzini@redhat.com>
References: <20261223190723.560259-1-pbonzini@redhat.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261223190723.560259-1-pbonzini@redhat.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/virt/kvm/kvm.git tags/for-linus
X-PR-Tracked-Commit-Id: dac9b004693f68b02a2848ead4a70c190233fdb2
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: fb988904e27938e4fa5ac818b33c99faafed94bd
Message-Id: <179807439041.2072735.2923317569926311001.pr-tracker-bot@kernel.org>
Date: Thu, 24 Dec 2026 01:06:30 +0000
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

The pull request you sent on Wed, 23 Dec 2026 20:07:23 +0100:

> https://git.kernel.org/pub/scm/virt/kvm/kvm.git tags/for-linus

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/fb988904e27938e4fa5ac818b33c99faafed94bd

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
