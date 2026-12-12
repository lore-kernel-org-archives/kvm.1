Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068391;
	b=JrNN20Qh34yVfSb/C1ghXw/4O84AJiRPflvIckqOHgwbSwm8ioO1HLnz2D81+PjguOvh
	 gNzJDps26tCPhWF5hbAU7aY1HQNpjmqPD9t4tUxY4RyQcXDPIebYi4lPJWUVWqrQlLs0p
	 0uzQqOpdlQnZVrEl9QuDd7NevVW9NnXiV8iynwYP10P7dOe44wXQmdztDi4Q/OzNDrFqE
	 +62xtbbMZdoaSEEr05kzHaO9ifVnq5Xr00Hn7Aos3XTd3kFrYEA0kVDzbnVvvyXuSPArP
	 pYijQsY2fZYe8iXfTf9owwofaHcMUxEeYfkoC+pk8xcrCc947MuziQhvhS1yu00gOxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068391;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=0Sme6R52d95kVcQ56lJU9yw4i3oGgzdlVLQ8Ig6xRMI=;
	b=KhpepLPeZkTNs2UGr/Ls1G3Leo028Kiq1LXfleH0W70B6d967EKYk9qpLllv1j6uxInP
	 uCRxfUmEm1ApbcmZuLU5lXlRciuui9AvnY+TRysKcrpQisCBZUZXBzRV6mU/B+0DN20Sn
	 XQLqAAlvzLQooW+jZ5FupYnggDk6tl6Zes99/2ZyZrRLRrCdZY2mAXM4cGX9wJD0HJ2r2
	 e0k7p4eWZzy+vQTALQ4yFPanEDvQT9wO8TONMWPWMZ4ZZzHt/15AETTaL9En0zkTu/IEB
	 09TnZ2Ps/D9CA2FFovGXZD0/ORMCEmFxMkmFluu/aXT/6rZ9sFf04NrWX0nISxodvAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="d7/pv2D5";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32579606A31A
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 09:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32579606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d7/pv2D5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797068391;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0Sme6R52d95kVcQ56lJU9yw4i3oGgzdlVLQ8Ig6xRMI=;
	b=d7/pv2D5R95S8DPbmr/aVTDpzDOJ5BpjGvUg3U+hX+WzZRr1fzIHQzdWtx9XFYuXXEc39G
	eaNAzNexGJMm8/SLSGcr7JppKrjdMz8tkopHMwY4eDx6Z51Lj09NOx6zyH5D2dBaG6rNHY
	LjUiYJ91aNje6B9qYWAZ+DpxAUWxfmw=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-280-xrWFAmJwP2SoTZOYIYx4-w-1; Sat,
 12 Dec 2026 09:39:43 +0000
X-MC-Unique: xrWFAmJwP2SoTZOYIYx4-w-1
X-Mimecast-MFC-AGG-ID: xrWFAmJwP2SoTZOYIYx4-w_1797068380
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AF9021800354;
	Sat, 12 Dec 2026 09:39:39 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 995801800447;
	Sat, 12 Dec 2026 09:39:32 +0000 (UTC)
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
Subject: Re: [PATCH v13 03/26] KVM: x86: Replace nr_vcpus_matched_tsc count with all_vcpus_matched_tsc bool
Date: Sat, 12 Dec 2026 10:39:29 +0100
Message-ID: <20261212093931.1356460-1-pbonzini@redhat.com>
In-Reply-To: <20261111180922.4177927-4-dwmw2@infradead.org>
References: <20261111180922.4177927-1-dwmw2@infradead.org> <20261111180922.4177927-4-dwmw2@infradead.org>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On Wed, 11 Nov 2026 10:08:59 -0800, David Woodhouse wrote:
> From: David Woodhouse <dwmw@amazon.co.uk>
>
> Comparing nr_vcpus_matched_tsc against kvm->online_vcpus at read time
> was always racy — a new vCPU can appear between the increment and its
> first synchronization — and it made "all vCPUs matched" an accident of
> arithmetic rather than a property with defined semantics. Replace it
> with a boolean maintained at synchronization time under tsc_write_lock:
> set in kvm_track_tsc_matching(), cleared when a new generation opens,
> consumed by pvclock_update_vm_gtod_copy(). The count remains as the
> input from which the flag is computed, and for the trace event.
>
> The consistent interface is the point. The flag starts true at VM
> creation, so a VM whose vCPUs never synchronize — a protected guest
> TSC (TDX, SNP Secure TSC) returns early from __kvm_synchronize_tsc() —
> is eligible for PVCLOCK_TSC_STABLE_BIT by design rather than by luck
> of the read-time arithmetic, and use_master_clock is true from VM
> creation on a TSC-clocksource host, before any vCPU exists; later
> patches build on exactly that. The default scaling ratio must then be
> initialized too (a zero ratio zeroes tsc_hz and turns the master clock
> straight back off), and the khz/ratio bookkeeping recorded even for a
> protected guest TSC: it is host-side state, which a scaled protected
> guest must not leave at the host's unscaled frequency.
>
> The cached state needs care at vCPU creation: the new vCPU is counted
> in online_vcpus before it is synchronized, and userspace taking
> vcpu->mutex first can hold that window open across a whole first
> KVM_RUN. Clear the matched state up front in postcreate — the old
> read-time comparison failed conservatively false throughout — and let
> the synchronization (or a racing host-initiated TSC write on the
> already-live fd) re-latch it; a postcreate aborted by a fatal signal
> just propagates whatever the state then is with a masterclock update.
> Only the instants between the online_vcpus increment and the clear
> remain stale-true.
>
> The explicit clear at new-generation start is currently overwritten by
> the unconditional recompute in kvm_track_tsc_matching(); it is
> preparation for later patches which consume the previous value.
>
> Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
> ---
>  arch/x86/include/asm/kvm_host.h |  6 ++-
>  arch/x86/kvm/x86.c              | 76 +++++++++++++++++++++++++++------
>  2 files changed, 67 insertions(+), 15 deletions(-)
>
> diff --git a/arch/x86/include/asm/kvm_host.h b/arch/x86/include/asm/kvm_host.h
> index ea48b1949316..18d7bb9fd8d2 100644
> --- a/arch/x86/include/asm/kvm_host.h
> +++ b/arch/x86/include/asm/kvm_host.h
> @@ -1232,8 +1232,9 @@ struct kvm_arch {
>  	s64 kvmclock_offset;
>  
>  	/*
> -	 * This also protects nr_vcpus_matched_tsc which is read from a
> -	 * preemption-disabled region, so it must be a raw spinlock.
> +	 * This also protects nr_vcpus_matched_tsc and
> +	 * all_vcpus_matched_tsc, which are read from preemption-disabled
> +	 * regions, so it must be a raw spinlock.
>  	 */
>  	raw_spinlock_t tsc_write_lock;
>  	u32 cur_tsc_khz;
> @@ -1242,6 +1243,7 @@ struct kvm_arch {
>  	u64 cur_tsc_write;
>  	u64 cur_tsc_offset;
>  	u64 cur_tsc_generation;
> +	bool all_vcpus_matched_tsc;
>  	int nr_vcpus_matched_tsc;
>  
>  	u32 default_tsc_khz;
> diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
> index 12f465040efc..1bb0136042a6 100644
> --- a/arch/x86/kvm/x86.c
> +++ b/arch/x86/kvm/x86.c
> @@ -1125,8 +1125,10 @@ static void kvm_track_tsc_matching(struct kvm_vcpu *vcpu, bool new_generation)
>  	 * and all vCPUs must have matching TSCs.  Note, the count for matching
>  	 * vCPUs doesn't include the reference vCPU, hence "+1".
>  	 */
> -	bool use_master_clock = (ka->nr_vcpus_matched_tsc + 1 ==
> -				 atomic_read(&vcpu->kvm->online_vcpus)) &&
> +	ka->all_vcpus_matched_tsc = (ka->nr_vcpus_matched_tsc + 1 ==
> +				     atomic_read(&vcpu->kvm->online_vcpus));
> +
> +	bool use_master_clock = ka->all_vcpus_matched_tsc &&
>  				gtod_is_based_on_tsc(gtod->clock.vclock_mode);
>  
>  	/*
> @@ -1327,20 +1329,23 @@ static void __kvm_synchronize_tsc(struct kvm_vcpu *vcpu, u64 offset, u64 tsc,
>  
>  	lockdep_assert_held(&kvm->arch.tsc_write_lock);
>  
> -	if (vcpu->arch.guest_tsc_protected)
> -		return;
> -
> -	if (user_set_tsc)
> -		vcpu->kvm->arch.user_set_tsc = true;
> -
>  	/*
> -	 * Track the TSC frequency, scaling ratio, and offset for the current
> +	 * Track the TSC frequency and scaling ratio for the current
>  	 * generation. These are used to detect matching TSC writes and to
> -	 * compute the guest TSC from the host clock.
> +	 * compute the guest TSC from the host clock. This is host-side
> +	 * bookkeeping, recorded even for a protected guest TSC — a scaled
> +	 * protected guest (TDX, SNP Secure TSC) must not leave the master
> +	 * clock computing with the host's unscaled frequency.
>  	 */
>  	kvm->arch.cur_tsc_khz = vcpu->arch.virtual_tsc_khz;
>  	kvm->arch.cur_tsc_scaling_ratio = vcpu->arch.l1_tsc_scaling_ratio;
>  
> +	if (vcpu->arch.guest_tsc_protected)
> +		return;
> +
> +	if (user_set_tsc)
> +		vcpu->kvm->arch.user_set_tsc = true;
> +
>  	vcpu->arch.last_guest_tsc = tsc;
>  
>  	/*
> @@ -1367,6 +1372,7 @@ static void __kvm_synchronize_tsc(struct kvm_vcpu *vcpu, u64 offset, u64 tsc,
>  		kvm->arch.cur_tsc_write = tsc;
>  		kvm->arch.cur_tsc_offset = offset;
>  		kvm->arch.nr_vcpus_matched_tsc = 0;
> +		kvm->arch.all_vcpus_matched_tsc = false;
>  	} else if (vcpu->arch.this_tsc_generation != kvm->arch.cur_tsc_generation) {
>  		kvm->arch.nr_vcpus_matched_tsc++;
>  	}
> @@ -1593,8 +1599,7 @@ static void pvclock_update_vm_gtod_copy(struct kvm *kvm)
>  	bool host_tsc_clocksource, vcpus_matched;
>  
>  	lockdep_assert_held(&kvm->arch.tsc_write_lock);
> -	vcpus_matched = (ka->nr_vcpus_matched_tsc + 1 ==
> -			atomic_read(&kvm->online_vcpus));
> +	vcpus_matched = ka->all_vcpus_matched_tsc;
>  
>  	/*
>  	 * If the host uses TSC clock, then passthrough TSC as stable
> @@ -9584,8 +9589,38 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
>  
>  void kvm_arch_vcpu_postcreate(struct kvm_vcpu *vcpu)
>  {
> -	if (mutex_lock_killable(&vcpu->mutex))
> +	struct kvm_arch *ka = &vcpu->kvm->arch;
> +	unsigned long flags;
> +
> +	/*
> +	 * The new vCPU is already counted in online_vcpus but has not
> +	 * been synchronized. Clear the cached matched state before
> +	 * trying the mutex: the old read-time comparison failed
> +	 * conservatively false throughout this window, and userspace
> +	 * can hold it open across a whole first KVM_RUN by taking
> +	 * vcpu->mutex before we do. The synchronization below (or any
> +	 * racing host-initiated TSC write on the already-live fd)
> +	 * re-latches the flags. A protected guest TSC never
> +	 * participates in offset matching, so for it there is nothing
> +	 * to clear — and no later sync to re-latch.
> +	 */
> +	if (!vcpu->arch.guest_tsc_protected) {
> +		raw_spin_lock_irqsave(&ka->tsc_write_lock, flags);
> +		WRITE_ONCE(ka->all_vcpus_matched_tsc, false);
> +		raw_spin_unlock_irqrestore(&ka->tsc_write_lock, flags);
> +	}
> +
> +	if (mutex_lock_killable(&vcpu->mutex)) {
> +		/*
> +		 * Aborted by a fatal signal: the synchronization never
> +		 * ran.

Sorry for the yak shaving, but let's just not drop mutex_unlock()
before kvm_arch_vcpu_postcreate().  This was not possible before
because kvm->lock was not taken and s390 took it in its own
kvm_arch_vcpu_postcreate().  But that is not a problem anymore!

> +		 */
> +		kvm_update_masterclock(vcpu->kvm);
>  		return;
> +	}
>  	vcpu_load(vcpu);
>  	kvm_synchronize_tsc(vcpu, NULL);
>  	if (kvm_check_request(KVM_REQ_MASTERCLOCK_UPDATE, vcpu))
> @@ -10061,6 +10096,21 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
>  	ratelimit_set_flags(&kvm->arch.kvmclock_update_rs, RATELIMIT_MSG_ON_RELEASE);
>  	kvm->arch.kvmclock_offset = -get_kvmclock_base_ns();
>  
> +	/*
> +	 * Start with all (zero) vCPUs considered matched, so that a VM whose
> +	 * vCPUs never reach kvm_track_tsc_matching() — notably when the guest
> +	 * TSC is protected (TDX, SNP Secure TSC) and __kvm_synchronize_tsc()
> +	 * returns early — is still eligible for PVCLOCK_TSC_STABLE_BIT.

Ok. :)

> +	 * scaling ratio must then also be initialized: with vcpus_matched
> +	 * now true here, pvclock_update_vm_gtod_copy() reaches the scaling
> +	 * path, and a zero ratio would zero tsc_hz and turn the master
> +	 * clock straight back off (permanently so for protected-TSC guests,
> +	 * whose syncs return before kvm_track_tsc_matching() ever requests
> +	 * the masterclock update that would recompute it).

Maybe -ETOOMUCHINFO?  A zero ratio would simply be wrong: "a zero ratio
would result in incorrect (zero) tsc_hz when scaling is supported."  The
rest is just downhill consequences of the bug, and the more info you put
the more it's likely to become stale  But fine I guess if you don't want
to change it.

Paolo

> +	 */
> +	kvm->arch.all_vcpus_matched_tsc = true;
> +	kvm->arch.cur_tsc_scaling_ratio = kvm_caps.default_tsc_scaling_ratio;
> +
>  	raw_spin_lock_irqsave(&kvm->arch.tsc_write_lock, flags);
>  	pvclock_update_vm_gtod_copy(kvm);
>  	raw_spin_unlock_irqrestore(&kvm->arch.tsc_write_lock, flags);
> -- 
> 2.43.0

