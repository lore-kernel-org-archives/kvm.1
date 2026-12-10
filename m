Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907324;
	b=eXVEbBTOr5YBo+3X/D23QufQo4Q4aLk4DDE9f6dr8YuqJRyZb3h5KSxUWp09OJqTa3GI
	 MnIqx2a1eVK6+enoCbSrKioohx9skcg1nEI7JYDF2VyYjldJzU4uHV8gvDVi8HyZyv2aA
	 QwBsb6udT+JPRM5uskyeMZqYmMSSGd2Q3cDw4zybeZHuNij4BKwMZAThRZInMQqOM7sgK
	 7fNIXVe/5B15lfZz1MX4SS7RoiXooglpOC1+/orfeppeNk0YINLcj/K2H37V0+SQe4RyZ
	 1KCpGYabAVdeJDYJUBbDX8CMCJ3Zfp3zJ1HdLlQ9U7kjpHKvUKY94ZKw6Gnd1i6pPOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907324;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=oixI5XJdOKPi/Vhn2iOKIGTSI4xKKRGH/GokBD3C2qI=;
	b=mqJUiimgfb1ouZWt+vHhxVzgOwWms57yw9Ir0k044/Een1Kxp3fmfpsuzSXxgxMm7xyc
	 VHydedKESA4s0otKJo6BqyGlh9Rz8wOVDr60vzQH97wcRCRAmZ1bPw50f6rD3UxgjLJQj
	 LOYv9+YMBIb5ZnW4Ym0HwhBpVLB22HuQSV9FInQFb23bH2h1s9a9iMshfiwDFqazXFfeq
	 fiKZY0qQQyg1tN5fKEAyq3n/g4cUVhUs7ioBUYex/J6yEkZtcXFJi1sbrU2h2pokJE6Hm
	 9oQm3oOWpzsVio7n8kUikakS7N/uhj3gfnFZUoG1FaQhQaGFWTdXPGLl1vQCXFVgIhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oeC9SccT;
	arc=none smtp.remote-ip=91.218.175.244
Received: from mta0.migadu.com (out-244.mta0.migadu.com [91.218.175.244])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3DF606A32D
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 12:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE3DF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oeC9SccT
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=oixI5XJdOKPi/Vhn2iOKIGTSI4xKKRGH/GokBD3C2qI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796907321; v=1; x=1797512121;
 b=oeC9SccTfLTXkD5U2llxYQGnVfOwS8ikGmrft9Zcq5/1VJ+RW+JhC9dP2YpNJ7hPwLy9bOks
 77LzsH3s/XbLHE2V4FKOf2jhyUZi7bD6+/+YH9V5GZRUd0RlBj8wkPgCodDa/Cczzs9Iyll4+X1
 e0cilM+A+xBJ7GwZVUoHythg=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7e512d3965284313;
	Thu, 10 Dec 2026 12:55:21 +0000
X-Mizu-Trace-ID: 7e512d3965284313
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c35549daeaso7655e87.0
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 04:55:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGOla5jqM3dWW4C6NIduaD5j69/1+/lR+Tr+/hTiU9xCG2a5WwP5YNttWT3x8/K+jcdC9Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHAcVc3s3vn5YT8+JNJksVeEj3PqadWINClmtFq0lB/p/vAuXC
	qczVgwSO3IP/ptJIhri/eJKq6Niy1D/Be0O/ToE/xQlqNAh9Y3ximBsyRC40wagbTjjkPUq5fkW
	AuakTz8Hs+oU8Yygo4cjTaj13Cr2abzHoqtEiitpu
X-Received: by 2002:a05:6512:2c8f:b0:5c1:5972:4216 with SMTP id
 2adb3069b0e04-5c46add80e4mr109738e87.3.1796907320094; Thu, 10 Dec 2026
 04:55:20 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207142851.3709151-1-justin.he@arm.com> <20261207142851.3709151-3-justin.he@arm.com>
In-Reply-To: <20261207142851.3709151-3-justin.he@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 12:54:43 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwpve8Akoz_r-5w+pVxQaH4hd0x9HQMqT0eyHY_FT94VA@mail.gmail.com>
X-Gm-Features: Aa3M54qz-6FlByUeqaq4JUT4QAUsApKGgKHhi0P57YhSAb28So7bR76knB0ZWXo
Message-ID: <CA+EHjTwpve8Akoz_r-5w+pVxQaH4hd0x9HQMqT0eyHY_FT94VA@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] KVM: arm64: Initialise vCPU state before KVM_PRE_FAULT_MEMORY
To: Jia He <justin.he@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, nd@arm.com, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	Sascha Bischoff <Sascha.Bischoff@arm.com>, Lorenzo Stoakes <ljs@kernel.org>, Dan Carpenter <dan@pereq.eu>, 
	Yao Yuan <yaoyuan@linux.alibaba.com>, Wei-Lin Chang <weilin.chang@arm.com>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jia,

On Mon, 07 Dec 2026 14:28:50 +0000, Jia He <justin.he@arm.com> wrote:
> KVM_PRE_FAULT_MEMORY calls vcpu_load() before the first KVM_RUN, while
> arm64 only initialises sysreg_masks, trap configuration, vncr_tlb,
> nested vGIC state, timers and PMU on the first KVM_RUN.
>
> Running vcpu_load() before then reads unsanitised guest sysregs and
> touches uninitialised nested state, allowing userspace with
> ID_AA64MMFR4_EL1.NV_frac=0 and HCR_EL2.NV=1 at EL1 to queue
> KVM_REQ_MAP_L1_VNCR_EL2 and trigger a NULL vncr_tlb dereference in
> kvm_map_l1_vncr() on the first KVM_RUN.
>
> Call kvm_vcpu_first_run_init() from kvm_arch_pre_fault_allowed() before
> vcpu_load(), matching KVM_RUN's init-before-load order. Keep the
> !kvm_vcpu_initialized() check ahead of an early signal_pending() check
> so that an immediate -EINTR does not finalise the VM, and document the
> behaviour in Documentation/virt/kvm/api.rst.

Could you reword the last sentence? What keeps an immediate -EINTR from
finalising the VM is the signal_pending() check being ahead of the init,
not the order of the two checks. IMO not worth a respin just for this,
but please fix if you do.

> Fixes: 34cfa9b3af17 ("KVM: arm64: Implement KVM_PRE_FAULT_MEMORY")
> Signed-off-by: Jia He <justin.he@arm.com>

Same testing as the previous patch.

Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
