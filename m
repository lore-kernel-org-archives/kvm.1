Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681855;
	b=YvzD8T2MGC5FbjEy/6XMWu3md3LsR0589nELhs6fVKI0N8TzW+dfMlFfO21fozGK79LI
	 13j+5iedFPHgjPoYzOQEL+gNgWVG+m8JSwJXO8PKMGBgjclOX1WyAWH4aCY/BxCgqqrHI
	 4Eogyr6JPUHH+rcSM4nFt2wuKuTFu48PK0KQtraepqgRD0lfYhFSrA4nOh6zoO2XjYu9S
	 P88SIJ6rVd2zlMucRRwZ89X1FNz0zdW6C+MgX6y3mutHcgfyrjN0rv4V7GOx/JPEvYpoD
	 wiRowQW7M4O+f8ySHzT1hmX3SCg5s4a2EgPZ38D2burGDxVJ89zSjEcAbupxtrFSH5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=dLjSfxpNPTLCrgknZ2mPStqMi1uXR4tOeC5Npz8W5Z0=;
	b=ArjzFAIxTMYi/Cvl9Ijv3VR39VtHagWVo8rPTi1/Kg7BZS+eIxMoIGherBOx0pNhsbX9
	 1BMzYuhEhWrTis++uJ+t2XU0AWi8V0mykeRK8dJprKORaBQ9HIL49Pks7bv38EmGRp2IL
	 96rCBdM6ohcNDalLZaVZkIsrv2jUQi4ijWjfJHNCxAQ+TvzzeBSPdJBQiFrGUeDEgU/xl
	 BVoQW4gm4rK6+ovN5pO8X6B/qY3nNagM7P1x0rxBH1pdwL1QfB7p9uuoy2aUBhAlLaZcW
	 XphEGhEDvTDvOyEPJqL82FfQf0CPg/yinVG8fxcLwamKiuFZl7Gq/yRimvj8+tO/b9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mnsexmm4;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D27A606A33A
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D27A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mnsexmm4
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1e7e3d078so27640595ad.1
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681854; x=1797286654; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dLjSfxpNPTLCrgknZ2mPStqMi1uXR4tOeC5Npz8W5Z0=;
        b=Mnsexmm4Gn7TGS8nOS7AiKlTCIMTua8jaRdaDKhhjqa3ekUTOx0OtIpGt+8+skAxPs
         4gTO2/6M1RytEFiPNc7tfNixwTOQIHpZtTiYjZTYW+Uk9iP49RUv0jMEMeNB0ZPpGhOC
         wpMi3Zcd9WpcOI2RfsLu5KVefnSvXhn13tqNnimGoEQJ7LV9gFAk2ophqy0vz5LYxmPQ
         TqNeH/g83fJ8cRRgburzQ3wuIDPdkqGTCPWGc33R3WDOSMLMZnfxCCLwewnW8buN2lqv
         9h9ykVVCasqrWGKJsPT6HT+3ttBew2elx6zZ/rJI9w+KmZA8wwD/CYLckNrLCvhX2J67
         vitw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681854; x=1797286654;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dLjSfxpNPTLCrgknZ2mPStqMi1uXR4tOeC5Npz8W5Z0=;
        b=KZzLjgs5IUARnv9CD8joMjHy6kOsW/NadFNoaLq+DHj2hCoXsCFNUbFqEbeKvw2dI0
         Cah2wUJA6nEDcBvDAL2iuuKJf0RVmktjziSnWvQxUvoaX2nbR9PDF3E3qfwMsrAZmsxg
         M7HPT0Ogp27RD+Ysra4yce/FUu7nCpXGl5vlMfpozfgY99PLgtEMdk+rE4oy0KWwmUtX
         1U/Z0ck56XN4SAFwcBruP55rqZK+frXEIaHrZGWB/Y9gnpAM+Ljs3NpcVPqRwHMXYiR8
         g9yIldjY7LLGDiwnt1yb77q6hwKwLuiRzCkSWCyJ+CS+/lWbx8HQZMgfDC3jNWkiUFnY
         Tsvw==
X-Gm-Message-State: AB4q+uFGqLKNEL1W03PKv2QPA2qryNP3MzsmSlu21NRKt0fCLIVIWWPE
	wZYFwNWc7QKqHXKGDv1RpWPNqKKsq6J8D6WZO5cSa6d8x7u0OFKx0lV1MtWhTXFGOB59iKeE3Xy
	Tk3FNxQ==
X-Received: from plbjl18.prod.google.com ([2002:a17:903:1352:b0:2f0:2039:7919])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:dacf:b0:2eb:3522:99f9
 with SMTP id d9443c01a7336-2f1ba12d041mr115666175ad.17.1796681854382; Mon, 07
 Dec 2026 14:17:34 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:28 -0800
In-Reply-To: <20261118-feat-kvm-tdp-mmu-rcu-barrier-v1-1-24106947c616@linux.dev>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261118-feat-kvm-tdp-mmu-rcu-barrier-v1-1-24106947c616@linux.dev>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668131816.59533.17239506733088331035.b4-ty@b4>
Subject: Re: [PATCH] KVM: x86/mmu: Wait for freed TDP MMU pages only before
 destroying caches
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Wed, 18 Nov 2026 10:44:51 -0500, Qiliang Yuan wrote:
> The TDP MMU frees page table pages from RCU callbacks, so that lockless
> walkers never see a freed table. kvm_mmu_uninit_tdp_mmu() ends with
> rcu_barrier(), which commit 7cca2d0b7e7d ("KVM: x86/mmu: Protect TDP MMU
> page table memory with RCU") added so that these callbacks run before
> the VM is torn down.
> 
> The callbacks only free the page table page and return its kvm_mmu_page
> to mmu_page_header_cache; they do not touch the VM. Still, destroying
> any VM waits for the RCU callbacks pending on every CPU, which accounts
> for most of the time it takes to destroy a small VM and limits how fast
> sandboxes that run one short-lived VM per task can be recycled.
> 
> [...]

Applied to kvm-x86 mmu, thanks!

[1/1] KVM: x86/mmu: Wait for freed TDP MMU pages only before destroying caches
      https://github.com/kvm-x86/linux/commit/288395b4d6b8

--
https://github.com/kvm-x86/linux/tree/next
