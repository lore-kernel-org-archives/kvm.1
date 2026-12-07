Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681932;
	b=enh0YmDREkSIQ9uNS739MOIKQngLjt/o9GQbF+Y19x+MsdjCuRv17eNlDXIHlc/D5BqY
	 hBqQ5YRlojCo8q+GZeOlBdMg80Vl8dmdmwy67bqxt5rS7KVpbH9knl8oPfLnbVA4el8pz
	 uqPaQyzW0adcOZdxXOZSSjyV4QDqQhPFZZihd8GIkP9onX9Da6f4XtCKVCPg4PTEVv30+
	 pXTY0DbnckyTiChoqQF3tR7LIzb1Dhf1EDduTJzbnTYHqX8f8C9Tlb/uQJCQxO0FK9oAI
	 O19xtiztVXu3jWrsfK0sn6flxqgQn7VQE9/rwEP6ju6dEdSpC5nlzlbqHMExbP0em9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=FX6vhVKTQ2g9Md5Nc9yplibx+os7mSVql4KiA4m/TwE=;
	b=pdg26G+zJHSo6o4senv4HcosTvmAIpLmm8uhqs7oDoCoFoNQy5+hHTHULvoJHwviQKi6
	 foV2bUtDM/duw1in/ZMWF+wP1gcGf+4LrYPNS2Z8ofbp+PvwV/VvsQIU2njnmfXdiQnIo
	 evizx2GVWvtWl3m2sPaeD3+YU9D6kM/AOg4a/mLDNw2n/mh9wBaY39xA5XXFgAFRUYKu1
	 vJE7IOrypXt3LCxSvv6e7vxfU+vWIhEOshxGvl3vscoX4k2o7LtW+I/o0n6ynT5jsEOrC
	 J4XEvahuywNZ+g5tgsgIhFl9pxBj8Q57ylIuV8Rp5aFXbAVuCaqIN8YTtSK5EwQozGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nuNMnh54;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E533B606A333
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E533B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nuNMnh54
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso79028a12.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681931; x=1797286731; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FX6vhVKTQ2g9Md5Nc9yplibx+os7mSVql4KiA4m/TwE=;
        b=nuNMnh54IsnUedTtqHVp3PWmioYuYE8UTrLrLTHLuqec4FHt02SJFA7BxjpmQ3DqoE
         pf3fuOdmq8M61XVoVAE5RXx9EYQ7gsFA4OQS8xitHP60IT+l2awCvkZDT7qvsQZOV0si
         wiVIFSZq32Up4fk1EcTRHR0lcSBLJbaLreaxJXNseODsMuEohmkjNadWTr7kUdHPluWS
         ziHROjV6dVVP3T/BLPhmfnulRd5+8lam3G4BUfdGn+p4I5JFdEvzmuDN/8aBzB4c5ZZf
         c+5Jr9rOIhvV3vf/pmFfoEA01WgN9UZfvhc27A0MG7nKiDBxvHtWeWcR0UmerhWh32tP
         3yJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681931; x=1797286731;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FX6vhVKTQ2g9Md5Nc9yplibx+os7mSVql4KiA4m/TwE=;
        b=Uw8dnpJSUvZfPTO9Jtvu0wX5QLzjj9VrEEYzpPlcmQSyVA1Wo6MsWIaWRvkdwivQP+
         uCxa7fDebsZVpRb+j1S4L5yO0IyP42nqXkrTbeixDEt5IPHhEv32O3Cj5vDysCkPzXqn
         1dM+m4bFUHLo0UfPoD5Ni7xlyS/wQ5fnFYduuoQktcrovridnv6moAbzGsCv24FzBvHO
         ++m7LLuGn+bum7PvRsBgYhZkD4LXi4A5nHos8qYAQLuhPXshClOlim+9ViT2vpIkNXq+
         AwqUNRW0OMULFOrPPrRb3AhV6GhZI+DwbcmwBv+TxNw9rkvOCNDqP3zmqFM6iPe7/99S
         9VsA==
X-Forwarded-Encrypted: i=1; AL+hErHMjoXd2jhiE6poa2UAMSaczKbpEDiUgVdNMgsdC4W8Vq2I/8Qjg+Rsbs+NM8SCfAhpERg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bW+39dEW0m8TQKHH6BRTHdoNZlH9gDyPNP+QBBzjli5Y8+Dw6
	HIDQQSXUEf2h/S+7jsDQoSJm3SyvJvvBBCUv3YntTaKTeB7iQjtUVG83P3Dg6rnSsqR5uc9TGDx
	7jHG8rw==
X-Received: from pgjg7-n1.prod.google.com ([2002:a05:6a02:8147:10b0:cdb:928c:57fa])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:a87:b0:3fb:6e73:ce4e
 with SMTP id adf61e73a8af0-41561431985mr11900063637.23.1796681931034; Mon, 07
 Dec 2026 14:18:51 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:41 -0800
In-Reply-To: <20261112190158.103091-1-jmattson@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261112190158.103091-1-jmattson@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668145836.60961.406966801637201598.b4-ty@b4>
Subject: Re: [PATCH] KVM: nSVM: Add CET shadow stack MSRs to merge_msrs[]
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>
Cc: Yosry Ahmed <yosry@kernel.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Thu, 12 Nov 2026 11:01:58 -0800, Jim Mattson wrote:
> When shadow stack is enabled for a vCPU, svm_recalc_msr_intercepts()
> disables interception of MSR_IA32_U_CET, MSR_IA32_S_CET, and
> MSR_IA32_PL{0..3}_SSP in vmcb01's MSRPM. However, because these MSRs are
> missing from merge_msrs[] in nested_svm_init_msrpm_merge_offsets(),
> their MSRPM bits are never merged into vmcb02's MSRPM, and L0 continues
> to intercept L2 accesses to them even when L1 disables interception.
> 
> [...]

Applied to kvm-x86 svm, thanks!

[1/1] KVM: nSVM: Add CET shadow stack MSRs to merge_msrs[]
      https://github.com/kvm-x86/linux/commit/1046a8f82f0f

--
https://github.com/kvm-x86/linux/tree/next
