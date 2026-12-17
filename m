Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516677;
	b=qJcG6FkeuEJ1LhSx3gXu77eWGSyj8KT8k45g0q+F1ZkFAShXvN5rC6EWRhmMGEYPdnjA
	 QmMyNayq6TMdqYuUM8q3GCRqPkwTL2jjkdtKLEhiLPv0Xcu4f/QXVLBuN4g3iI3ZfcOk2
	 9XasEq9wn3OcRP8rHJD/wrLKwgYCkzcfPvVYuzZD1mbIoHtPcfj9GMoYeuTZt1HCcKQ1q
	 NxEz41JN/f0cIkH82JuuO6FH6EJnGMepGnDdxc3qyaEMdLAbXZwny/TVJqeAic0r+ieJ+
	 +n+QAc50sEiRETdTtaOBS3mIMQ5DH+MxBH+1/VbZt9YOvSrOmTUMiQP3PXoDuQeyvwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=MUTkGbW9zV8xQqWwHkfFpydlxxyqZ9K/cOxvY4xwUD0=;
	b=k9IX1u5GM5+gQLwnLjCN3BBAk6MRoI19UWJOrOXllqDh/U29qdOaiToWyPbNmmNDQGB5
	 hGgO82Derunt531idtdM+ouqUnWXRdU4iRK35XSdANwo5jh8VofLH6JF7urWx4BIH4XsF
	 LtPEF1cXuTqYsK89Ewt8dnDs7OFbwR7mp/afyoXsEoIRbWTpVxPJzutnMfbZtwNd1QM0R
	 jPQyvszZq622DJtoB97Gr9F5wnEo1afbQMVsrrVPuJWtTF9BIUUCVdWBTs3OxDzdCgURe
	 +yRZAUjTxG7sB/4BK6YEZxIn/HBezk4m3iLHe5n/Wiy4IRu53C0+bUq3t4UhlLLezfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MDap5CTK;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE8F606A323
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 14:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE8F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MDap5CTK
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so11068925ad.0
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 06:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797516676; x=1798121476; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MUTkGbW9zV8xQqWwHkfFpydlxxyqZ9K/cOxvY4xwUD0=;
        b=MDap5CTKRsxFmV274UG6QitrCWDNp6VVgZJS2l/yBM77hLl/+ux/8PLE1yWMfzmcK+
         6/QLYvLSeHSO18t77EUVywxzhg5Kp1rMzxZDCkA/H2WH83XuULL3+SHHdYuCe9X7GNrF
         HAyGbTZqa+TWBraYTOsLQtLq4DUx8NIKImmaWre5N8X+lo1BTqbCEqjLTZqCQwaLnSVP
         r/eCEuB8U7GzGDcPap2R3AFrPNR/PAE2/D/3e82SghwYpyEsM3Z3d4cWe4e08hHl6xZW
         LrOCmJ6OQrFnHoqTKQkO68siW7GvRp0x1qUvIGdUPAxlVcoISzWlCUGp68u/6C7eYepp
         wlCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516676; x=1798121476;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MUTkGbW9zV8xQqWwHkfFpydlxxyqZ9K/cOxvY4xwUD0=;
        b=hyVXLTje8ZFswqaC9rFesMnr4XfA3xgS7FQK2RCEkxDpRkHPk88PXvvbvf84beMgRa
         Yl1hgD9O8PaaJXT3LfBsJvA9AUK2IyrhCyYdJjImjt9Ty9kxxciTUD1/CVw3iw1yMBpG
         5yKeytYs49+aKtnPoZNmUZLGIXlIpFflFQzqw/kv291oiK5KjKat8t11B/THnPX3dSo7
         VxcH4xuD+xSBaxl5uLb26hsPlEWuC1s8s4GXKyuBglknmg2zT5hmT4LMH/EJdNpXM3p5
         kCPP3mvX+KYjODmGB96YfZCQQCwGCXVW20M3qgrCzQSRVePF3aCVhVEmHJx6jAN7vkI1
         h/1g==
X-Forwarded-Encrypted: i=1; AL+hErHHdgiA3RqUypNrbGycLNarYxzntAHBkcz/Xgv5nCCdz2F9nGpTIj5jVip5xGOshhY4v9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmWidzZFcSNPtCvjt0d8aCgtsB/oGLvjjbKL+b2C1hC0+t7Bz5
	rSLYKr6Mm4ZLyyR54qB/uXhxu+IM9xAVD/6K3ZGaOrxW6ChSDT6F/sX9JEBMCV/vr2K/nIvpnbN
	3XBLQxg==
X-Received: from plbmg5.prod.google.com ([2002:a17:903:3485:b0:2f0:37ba:7b3a])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:da92:b0:2e9:a16b:c251
 with SMTP id d9443c01a7336-2f5488dc775mr20498445ad.3.1797516675838; Thu, 17
 Dec 2026 06:11:15 -0800 (PST)
Date: Thu, 17 Dec 2026 06:11:15 -0800
In-Reply-To: <20261216225235.1537849-2-avagin@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797456751.git.avagin@google.com> <20261216225235.1537849-2-avagin@google.com>
Message-ID: <ayPtg-4uSI4MMwsi@seanjc-mac.roam.internal>
Subject: Re: [PATCH 2/3] KVM: Don't corrupt gfn_to_hva_cache if
 kvm_gfn_to_hva_cache_init() fails
From: Sean Christopherson <seanjc@google.com>
To: Andrei Vagin <avagin@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Jim Mattson <jmattson@google.com>, Yosry Ahmed <yosryahmed@google.com>
Content-Type: text/plain; charset="us-ascii"

On Wed, Dec 16, 2026, Andrei Vagin wrote:
> A failed kvm_gfn_to_hva_cache_init() leaves the cache partially
> initialized for the new range (generation, hva, memslot), while ghc->gpa
> and ghc->len still describe the old one. The cache looks like a valid
> cache of the old range, but every access through it fails with -EFAULT
> until the memslot generation changes.
> 
> This breaks callers that use ghc->gpa to decide whether the cache has to
> be re-initialized, e.g. the nVMX VMCS link pointer cache: after a failed
> init for an unbacked GPA, nested_vmx_check_vmcs_link_ptr() fails a valid
> VMLAUNCH/VMRESUME with the old GPA.

I would much rather invalidate the GPA and HVA, e.g.

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 40ad39e8b1c6..3c6f50d89953 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -3557,11 +3557,11 @@ static int __kvm_gfn_to_hva_cache_init(struct kvm_memslots *slots,

 	/* Update ghc->generation before performing any error checks. */
 	ghc->generation = slots->generation;
+	ghc->gpa = INVALID_GPA;
+	ghc->hva = KVM_HVA_ERR_BAD;

-	if (start_gfn > end_gfn) {
-		ghc->hva = KVM_HVA_ERR_BAD;
+	if (start_gfn > end_gfn)
 		return -EINVAL;
-	}

 	/*
 	 * If the requested region crosses two memslots, we still

> It also breaks callers that keep using the old range after a failed init,
> e.g. the Hyper-V VP assist page after a rejected write to MSR_KVM_PV_EOI_EN,
> which shares the cache.

Do we care?  If we do care, overlaying the VP assist page on the PV EOI struct
is a horrific hack that shouldn't exist, and kvm_lapic_set_pv_eoi() should be
responsible for restoring its cache.
