Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170361;
	b=BEteSVVCJF3+x1aONbOYmH0vYnQDFmVxEFEAkaPlTv0rqfooUPFEC1ZPoOLdod9EKOdt
	 vcdQFjZZRMP3rqdUI9Epe8sl/vEfYj5eb0OVe3z1GCZ2H1G6Y24FfWoUHzve00mMjh7tx
	 pcTxryNuNxyZsSHZeGnJ+KJVM41QTHTdrXs3qEDaC9G8Qq+eNdkCKxejxqAs952Vm7lrE
	 mg9yDawsSVRR2nnoLgxpzvgbhUwhdqQ8vmXQC9Bs4cRF0UCHAMVPfg+FS4FcUpD8ryl9l
	 gM4fiI2BD531ERHnrQ1UEf9H5TmvFbwBKNq04pg400MNjswuTW7zkMPBICbeuWl/oSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Dn+8X4MUNSGVIP4XX/nDhMIjgeILxPHtfyQry+puaFs=;
	b=HVt7gUFY/n7ipKaXjEGIcAY+eDuTZPmZMt6WHPOfbBv4H/8JXr4yL9PbO9BCCt5zvI/V
	 fg/uxzSCxZIDhZh0U6Y8NcXtE+YNNaJrp1wBDI1CDxXmmMGgxT/TrOjJMRvL6IqhEmtlz
	 K2KIawKLLL9YLNSTPLguooHZk4Fi4dNUZd0fhHHjYd7Z5SC5LGiFDL8AGUaqT9/oJg5e5
	 kETC2JmeFR1Ml8/93nY4v71N1McseQiuf0AnJBcz7iNzhAIH+EOTpOGPPMu7/8bH9FOow
	 i2YHQ/T5UaGcLO6xuTOqfBwqBrm26Y3DNhv1+2taq0oAqPpTkiRFqqDegROB8e8Kf/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MmCrTJeA;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30432606A322
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 00:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30432606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MmCrTJeA
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57eb946e261so3413605b6e.0
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 16:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170360; x=1796775160; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dn+8X4MUNSGVIP4XX/nDhMIjgeILxPHtfyQry+puaFs=;
        b=MmCrTJeAL+n2ZOPCsPtUFkCtlZIHNxQb3ugV/72CPN/+bPidgFrDasN8vmjdvV2QAn
         sOP41uMM+DgxS0pOcwd6/S69NwWFErklKvRqlMoVrGhqhXKFL8bLDL2PJdQ0ola/26NG
         J07KyvmSyArAIvteVT3kofupopTrTsRufzIaTSwHOlK3SjoltMvgnJBjrgkKKitQPwKV
         Ooc1qscca4XFOEz6JBaD3ddybiSVKLgTWnpjAgrpJzuIckOTCd9gJ6kCVLWiCI3jvzwR
         /f0kferWgWtdzPSPbFxHUCI7jcheVmL7K5S1bYlY1YcUn/k8SVUFS6FWjuv3ROf+Rt5/
         A4LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170360; x=1796775160;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dn+8X4MUNSGVIP4XX/nDhMIjgeILxPHtfyQry+puaFs=;
        b=rehupiN1oImmEqFB3xrAFR7GXJfTmQX7Uemqg4UIljs94lb6sfNKEyVqbdxU3Rl8VU
         4G/S66LqkjhXwOLW3mZp/e9eLQfDW6Rx4AlQGVU3YIofwvNx6tUmMQT//WDJvggr7ca+
         tI2J+GG2pm0F93k6tFfjCx592RJ5LXzbXe7tNQXYx+8E+xbBsNr3cwldEkUg6QQwaWC7
         bzXnYuAbhGgQVPZ/8ZjIMRJkCNLt3H/yP2lcEpF4ShaJ/NuXK4u31ZLCsCVjxQsH/ngA
         hXKVSSo53ObwjHTOOJiiQVQeJuR1qwQduWyuemlFrkM6LNMie6lQK6FI/N9usqOWaBSA
         MWIw==
X-Forwarded-Encrypted: i=1; AL+hErFG6fu0KAFYp1jfCBnoQrdLdSOdzx74zAajH+mlpLCqPHV1HS7oh8M2bGauNK8FOAlQj84=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bqyFjbJWTDsUoxP7WxxHMZDHT0iusZ55pPzwbpnLFd1dintcd
	8mhqN+z+B8MuncrXxg4LhFqipCZC3SNebOoHJBEvm0+7A5Ssbn1efg56+D0BQ4PY3mGnUzgDY0M
	NH9yqpQ/ooL2JnlIxgUCt2s3lNg==
X-Received: from iocow25-n1.prod.google.com ([2002:a05:6602:c5d9:10b0:9e9:eb8f:d448])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:244e:b0:53b:87e5:8c95 with SMTP id 5614622812f47-57a0ba52c9fmr37135189b6e.37.1796170359821;
 Tue, 01 Dec 2026 16:12:39 -0800 (PST)
Date: Wed,  2 Dec 2026 00:10:52 +0000
In-Reply-To: <n4ii5ih6szqxjklqxbqzun3bjd4saku3aqqvhq4wf4kq3dipoo@3r2j3exwocw5>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123232647.3733149-1-coltonlewis@google.com>
 <20261123232647.3733149-2-coltonlewis@google.com> <867bi2z87n.wl-maz@kernel.org>
 <20261124202215.3731849-1-coltonlewis@google.com> <87a4my7yhg.wl-maz@kernel.org>
 <20261124221616.4155034-1-coltonlewis@google.com> <n4ii5ih6szqxjklqxbqzun3bjd4saku3aqqvhq4wf4kq3dipoo@3r2j3exwocw5>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001239.2291312-1-coltonlewis@google.com>
Subject: Re: [PATCH v2 1/2] KVM: arm64: nv: Discard undersized TTL hints in compute_tlb_inval_range()
From: Colton Lewis <coltonlewis@google.com>
To: Wei-Lin Chang <weilin.chang@arm.com>, Marc Zyngier <maz@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Oliver Upton <oupton@kernel.org>, 
	Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Steffen Eiden <seiden@linux.ibm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Dan Carpenter <dan@pereq.eu>, 
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 25 Nov 2026 09:56:18 +0000,
Wei-Lin Chang <weilin.chang@arm.com> wrote:
> For the other option, how can we recognize when a tracking entry can be
> safely removed?
> i.e. No more shadow mapping in the tracked nipa range.
>
> We don't even know for certain what shadow mappings exist in the first
> place.

Every tracked range [nested_start, nested_start + map_size - 1] is
aligned to a single host stage-2 granule size (PAGE_SIZE, PMD_SIZE, or
PUD_SIZE), so it corresponds to one PTE slot in mmu->pgt at the level
matching map_size.

Under write_lock(&kvm->mmu_lock) after kvm_pgtable_stage2_unmap(), a
single kvm_pgtable_get_leaf(mmu->pgt, nested_start, &pte, &level, 0)
shows whether anything remains under that slot:

- !kvm_pte_valid(pte) && kvm_granule_size(level) >= map_size: the PTE
  at (or above) that level is invalid, so neither a block mapping nor a
  child table exists anywhere in the tracked range. Safe to remove.
- kvm_granule_size(level) < map_size: a child table is still linked
  there (for example page mappings under dirty logging or partial
  -EAGAIN mappings), so sibling entries may remain live. Keep the
  tracking entry.
- kvm_pte_valid(pte): a live mapping still covers nested_start. Keep it.

Because stage2_unmap_walker() unlinks an empty child table in
KVM_PGTABLE_WALK_TABLE_POST, that child table also reaches the first
case once all of its leaf mappings are unmapped.

I will send v3 with this check shortly.
