Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928041;
	b=HIO9N+3MP7wmV/fEBICX9zxcgZqPGmqcrpbxk7HgIyVX4xPcORSv8IvGn5e29q6702gq
	 TmPSwSV1SaJOBQ2aA9efa39wfDg3q48JRyCGLgRSWikR/1nB9vPvvfHj7BSTzO6290lKZ
	 Ryh1tIfvT0gxGYj9jZ9d3zuuskOb1WlvT4T991oIL4m4sWPyLWj4DuZJM1vPXQO6/iNDB
	 fwAYhG8Cvk4wbDAyP3t717bugH8svGQyymwDLJcXIQmuPULHzL+7HNkXUMidXKgY30OtQ
	 AOqPGlvt0Sh2D8K0HkhNhTTmJ3m41zEHh9v5GyQusjrlP6HAVuTVbe8HKBizkfNsE1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928041;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uZifwZt8uytyQecOfdYlcI6qxSEFd83qZ8mhDKBzRHk=;
	b=4n16XZJtX6mxNryGeuWVofOK+y0KBInq24grQZU/u4lwKbKUsXbCVZFaaI9Y4rF9mxC6
	 mzpomWnmdCX5sWjjr2ffmlsd4UH0UaV2iwFhDeKpOzDBzoj/nQry+2DERwszu4NK+PWYs
	 1AZ8/4h7sZw9uxVxmfN2494iVlsuyV6dQfGHavn9tERjdXL8IFes/7up/t2Lsqha8HkZk
	 IO6wYph4wLB7ngQeQNuR3vySM8in44CgdhtFJwV/kq/j6enO+0qD63OtiRu6efZ96uXqI
	 cvgUJk10yWdKVJ36kTg7BUh2OU26R5YESgozP1Cmkr7YRido0428mx+FkUYkxA5RO+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eazjOKkR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB387606A31D;
	Thu, 10 Dec 2026 18:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eazjOKkR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C77831F00A10;
	Thu, 10 Dec 2026 18:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928041;
	bh=uZifwZt8uytyQecOfdYlcI6qxSEFd83qZ8mhDKBzRHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eazjOKkR22CJ8eim3LeURDfaoX1V+fFff9+DJkmpwYO+/Jv4DTrt91Tp9zzmTByYY
	 1DMnVVRU7M0GxhVrfGxJM5QlXq0gwJbbZm4Gx4VFaVxxSbBrlvoRZDd7PmLQnx9H6u
	 3nqy/2QFBIVspHjOLue3QKRPJnDYDcFdBt+d0mkKiy1FjUngb1fMt3+mjY+XmuQ60x
	 UVPTcX86B6FrvOTp24kJxJM6ZATyIB8Uae0VB3/fErS5bdsqlggp20Twwnhor6eF7R
	 nsuCcJqjhEMXS/+SlGdbvOI105sR0O5SPv1T3ohYPsWQTHxJYu7r3315J3VwFBE59L
	 ZEWcSWLKI4FrA==
From: Sasha Levin <sashal@kernel.org>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Sean Christopherson <seanjc@google.com>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Kai Huang <kai.huang@intel.com>,
	stable@vger.kernel.org,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH stable] KVM: x86/mmu: Reload MMU on *every* page pre-fault attempt/iteration
Date: Thu, 10 Dec 2026 13:40:27 -0500
Message-ID: <2026-12-10-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209124714.200120-1-pbonzini@redhat.com>
References: <20261209124714.200120-1-pbonzini@redhat.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> [ Upstream commit 355323a4dc945d0176f54c324aa44943820f932f ]
>
> Reload the MMU (which is a nop if the MMU doesn't need to be reloaded) on
> every attempt to pre-fault a guest page, i.e. when the page fault path
> signals that the caller should retry.

Queued for 7.3 and 6.18, thanks.

> Cc: stable@vger.kernel.org # 6.11.x

6.12 needs more than this patch: kvm_mmu_reload() there doesn't free obsolete
roots, since 6.12 doesn't have 20a6cff3b283 ("KVM: x86/mmu: Check and free
obsolete roots in kvm_mmu_reload()"), and the patch needs a context rebase on
top of that. Could you send a 6.12 backport that includes it?

-- 
Thanks,
Sasha
