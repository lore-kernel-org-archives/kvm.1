Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076629;
	b=Znv1M0v8a4d3Ss4UWqmjWAY6GB3FbuqaKMzdCsGyqW9ezVjbfCiCFqbENvwYs8ZV7xbx
	 oU7YBMm3Q/pDxlhmkrtulSCy3614CbWbhmo/mEe8I69fC/Gfto5lxcm9edpxRctYqUXsb
	 8tE4Hu9pdqwKXO+OmpZkxAUCRkK7pwZYbQ5x7dKTUYnqK9BTKFFALjMf9sX+9XHXHvuKo
	 CLlTpyikjy1Zq786O6XigGb7SY6fKawVt8F+CyZsKI2OvARST66Tqwibnuj/w8BZQBLgB
	 sKQ2XwP6Zb1mTBD9g1SLpF1V67viSkyvCccYZwEaP0zxYqrE775NBvuO/cvgiVbN5mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076629;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=dM3Aa8h9qPYRmXm0x+RRyog3yozASruirdcNMA8KvXE=;
	b=ekqR2SpXQudEM358XZWITFbVrXY+3+cxiSGPnZOieIgJ33sI2U4QZg7TNblSccbgswpx
	 OvOFsUb0Xd4fTajClmRzGK/aYLis68qVTf0ATkik4GPtKXncGxkAMkEs3Re9UvWDGBQO1
	 zWI3CSzvICzUr46tWQsHOB/Y+WvrLspHUG0G99n/kfqG4FrSbVVub+t1dD/ti/OpPBGcL
	 zqxvRxqvv9SSpt1/6/Svwdq8oDmioUCVtBNlKn/Glb7hWstxXdwPjWZv1N80OnHM1DAXh
	 +8yPbYvJZ4VEIRkaTh5yk35J1cigsXi2mcdCNcv7CVhg8NGNv+4tW+ZdBlLhwWRAKVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RmndvcwV;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B122F606A32C
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 11:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B122F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RmndvcwV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797076629;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dM3Aa8h9qPYRmXm0x+RRyog3yozASruirdcNMA8KvXE=;
	b=RmndvcwVucX1R1uU4TA/H2GX3d7jQr4wJnkDhbB4pNmcNCY/ed52bAVzhke8cYsJhWETu7
	ZY7cCros0g6gg2txZJBULngClpVKEEmAaifXre5WfZvobfj+hiXV+JKjA7aBKgkMBgmpB4
	96xzP53PubzRU8Bm6/EdmcTEyrfnohY=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-68-2nKfN77GN56PYsj6tHHbkQ-1; Sat,
 12 Dec 2026 11:57:03 +0000
X-MC-Unique: 2nKfN77GN56PYsj6tHHbkQ-1
X-Mimecast-MFC-AGG-ID: 2nKfN77GN56PYsj6tHHbkQ_1797076620
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8D55E19560AA;
	Sat, 12 Dec 2026 11:56:59 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D02C430002C9;
	Sat, 12 Dec 2026 11:56:51 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: David Woodhouse <dwmw2@infradead.org>
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	xen-devel@lists.xenproject.org,
	x86@kernel.org,
	Sean Christopherson <seanjc@google.com>,
	Paul Durrant <paul@xen.org>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Juergen Gross <jgross@suse.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Jack Allister <jalliste@amazon.com>,
	Dongli Zhang <dongli.zhang@oracle.com>,
	joe.jin@oracle.com,
	David Woodhouse <dwmw@amazon.co.uk>
Subject: Re: [PATCH v13 13/26] KVM: x86: Keep the master clock trustworthy while the VM has no vCPUs
Date: Sat, 12 Dec 2026 12:56:48 +0100
Message-ID: <20261212115650.1387749-1-pbonzini@redhat.com>
In-Reply-To: <20261111180922.4177927-14-dwmw2@infradead.org>
References: <20261111180922.4177927-1-dwmw2@infradead.org> <20261111180922.4177927-14-dwmw2@infradead.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On Wed, 11 Nov 2026 10:09:09 -0800, David Woodhouse wrote:
> +		/*
> +		 * The generation's offset can be reused directly: it is in
> +		 * this vCPU's scaling domain, because every generation is
> +		 * opened by a vCPU (the initial VM-creation generation is
> +		 * not matchable) and set_tsc_khz() derives the scaling
> +		 * ratio deterministically from the kHz value, so two vCPUs
> +		 * at the same frequency carry the same ratio.
> +		 */

Comment belongs much earlier in the series?

> +	/*
> +	 * While the VM has no vCPUs, nothing can refresh the snapshot
> +	 * after a host suspend resets the TSC (both the resume
> +	 * compensation and the clocksource notifier work through vCPUs),
> +	 * and firmware may re-init the TSC to an arbitrary value —
> +	 * including one below master_cycle_now, which would underflow the
> +	 * delta. Sanity-check the snapshot against the raw clock in that
> +	 * window, and use the fallback clock rather than return a

s/in that window/while online_vcpus is 0/

> +	 * discontinuity flagged KVM_CLOCK_TSC_STABLE.  Both sides of the
> +	 * comparison derive from one coherent {ns, TSC} sample, so a
> +	 * preempted reader cannot fake a discrepancy.

What does that even mean?!?

Something like "and use the fallback clock if the snapshot and the raw
clock disagree.  This is better than causing the clock to jump while
KVM_CLOCK_STABLE is set."  I guess.

The second part could be "Both sides of the comparison must derive from
one coherent {ns, TSC} sample, because the reader could be preempted here".
But that'd be just stupid to do.  Drop it.

> +	 * the first vCPU's creation can see online_vcpus already raised
> +	 * before the postcreate refresh has run and skip the check
> +	 * against a still-stale snapshot; that narrow window existed in
> +	 * full before the check did.) Once vCPUs exist
> +	 * the check must not run: the raw clock's and the masterclock's
> +	 * multipliers quantize the frequency differently, drifting apart
> +	 * by ~0.1ppm, which would trip a 1-second threshold after a few
> +	 * months of an undisturbed snapshot and make the host-side clock
> +	 * jump while the guest's pvclock sails on.

Ok.

> +	 * A VM genuinely parked
> +	 * with no vCPUs for those months serves the fallback clock from
> +	 * then on — the conservative direction for a snapshot that old.

s/serves/uses/ and no f***ing em-dash.  Again, either this is Claude
or we found who taught it how to write comments—you. ಠ_ಠ

> +	 */
> +	if (unlikely(!atomic_read(&kvm->online_vcpus))) {
> +		u64 chk_tsc, delta;
> +		s64 chk_ns, diff;
> +
> +		if (!kvm_get_time_and_clockread(&chk_ns, &chk_tsc))
> +			return false;
> +
> +		delta = chk_tsc - ka->master_cycle_now;
> +		if (kvm_caps.has_tsc_control)
> +			delta = kvm_scale_tsc(delta,
> +					      ka->master_tsc_scaling_ratio);
> +		/*
> +		 * Two-sided compare rather than abs(): abs(S64_MIN) is
> +		 * S64_MIN again, which would fail open on that one value.
> +		 */

Pointless since you could do (u64)abs(delta) > NSEC_PER_SEC and that
would handle S64_MIN.  Drop the comment.

> @@ -10039,8 +10094,19 @@ void kvm_arch_vcpu_postcreate(struct kvm_vcpu *vcpu)
>  	}
>  	vcpu_load(vcpu);
>  	kvm_synchronize_tsc(vcpu, NULL, false);
> -	if (kvm_check_request(KVM_REQ_MASTERCLOCK_UPDATE, vcpu))
> +
> +	/*
> +	 * Refresh the VM-creation masterclock snapshot (see
> +	 * kvm_arch_init_vm), synchronously so that it is valid even for
> +	 * userspace which queries the clock before ever running a vCPU.
> +	 * Likewise service any masterclock update the synchronization
> +	 * above requested on this vCPU, which would otherwise languish
> +	 * until it first enters the guest.
> +	 */
> +	if (kvm_check_request(KVM_REQ_MASTERCLOCK_UPDATE, vcpu) ||
> +	    vcpu->vcpu_idx == 0)
>  		kvm_update_masterclock(vcpu->kvm, NULL);
> +
>  	vcpu_put(vcpu);
>  
>  	/* poll control enabled by default */
> @@ -10510,9 +10576,13 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
>  	seqcount_raw_spinlock_init(&kvm->arch.pvclock_sc, &kvm->arch.tsc_write_lock);
>  	ratelimit_state_init(&kvm->arch.kvmclock_update_rs, HZ, 10);
>  	ratelimit_set_flags(&kvm->arch.kvmclock_update_rs, RATELIMIT_MSG_ON_RELEASE);
> -	kvm->arch.kvmclock_offset = -get_kvmclock_base_ns();
> -	kvm->arch.all_vcpus_matched_freq = true;
>  
> +	kvm->arch.default_tsc_khz = max_tsc_khz ? : tsc_khz;
> +	kvm->arch.apic_bus_cycle_ns = APIC_BUS_CYCLE_NS_DEFAULT;
> +	kvm->arch.guest_can_read_msr_platform_info = true;
> +	kvm->arch.enable_pmu = enable_pmu && !kvm->arch.has_protected_pmu;
> +
> +	kvm->arch.all_vcpus_matched_freq = true;
>  	/*
>  	 * Start with all (zero) vCPUs considered matched, so that a VM whose
>  	 * vCPUs never reach kvm_track_tsc_matching() — notably when the guest
> @@ -10529,14 +10599,30 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
>  	kvm->arch.cur_tsc_scaling_ratio = kvm_caps.default_tsc_scaling_ratio;
>  
>  	raw_spin_lock_irqsave(&kvm->arch.tsc_write_lock, flags);
> +
> +	/*
> +	 * Take the master clock snapshot now, so that KVM_GET_CLOCK works
> +	 * before any vCPU exists. It is refreshed again when the first
> +	 * vCPU is created, in case the host clocksource changed (and
> +	 * changed back) in between: pvclock_gtod_update_fn() does not
> +	 * notify a VM with no vCPUs.
> +	 *
> +	 * No TSC generation is established here: cur_tsc_khz stays zero,
> +	 * which no vCPU frequency ever equals, so the first vCPU opens
> +	 * its own generation with its TSC starting at zero, exactly as
> +	 * it always has.

No comments referring to the past.  Add it to your skill.

> +	 *  Letting it match a VM-creation generation would
> +	 * make the first vCPU's TSC start at the cycles elapsed since
> +	 * KVM_CREATE_VM — a silent guest-visible change over an unbounded
> +	 * window — and would hand it a stale offset when a host suspend
> +	 * reset the TSC in between, since the backwards-TSC compensation
> +	 * in kvm_arch_enable_virtualization_cpu() detects the jump only
> +	 * through existing vCPUs.

Again, why does it have to be so verbose?

"Leave the TSC generation to zero; because cur_tsc_khz is zero, the
first vCPU will start the first actual generation and the TSC (unless
it is protected) will be set to 0 at that time, rather than ticking
from VM creation."  That's it.  As in other cases, no need to describe
the mountain of consequences coming from a wrong choice.

Paolo

> +	 */
> +	kvm->arch.kvmclock_offset = -get_kvmclock_base_ns();
> +
>  	pvclock_update_vm_gtod_copy(kvm);
>  	raw_spin_unlock_irqrestore(&kvm->arch.tsc_write_lock, flags);
>  
> -	kvm->arch.default_tsc_khz = max_tsc_khz ? : tsc_khz;
> -	kvm->arch.apic_bus_cycle_ns = APIC_BUS_CYCLE_NS_DEFAULT;
> -	kvm->arch.guest_can_read_msr_platform_info = true;
> -	kvm->arch.enable_pmu = enable_pmu && !kvm->arch.has_protected_pmu;
> -
>  #if IS_ENABLED(CONFIG_HYPERV)
>  	spin_lock_init(&kvm->arch.hv_root_tdp_lock);
>  	kvm->arch.hv_root_tdp = INVALID_PAGE;
> -- 
> 2.43.0

