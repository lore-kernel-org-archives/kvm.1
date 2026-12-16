Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459722;
	b=qk0qj7WQsJJMRJVljzSCmRSA67vBnYFWv/5yPnj7Dhi1NLMmbEepb9K1jnDKhnYEuHqE
	 HiH5JFcUZwIFsN1hfIATD6MbKcksVp82DuHQbg6iRgod/7b8mUju3hNEy9S6UZNDJih9y
	 pOT3ImFtA2MQ+NpEm78FpeBJ/qaoOBNhqTLCYpFXA9rA6u/kpLTvlDL9JhEYDg+D2ULzs
	 k9HhQRdOKk1KCifiFoWjf/5todCYNoQQKlqSMizG3MKD/8WVahiJACCmCNf0QqHcxx8H9
	 wGo1IAVyTZHPZC9YOCtkAQkBj1HH+g0rrdQJk4wAp+1cMdYFGSYfVyJV4gP8lEMAAXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=PB2pE3JnNZkXEMgq2XJtNgDbAeg2IjmhH4iU8xQatbg=;
	b=OGQ1ByKt8CgESKiMAwsRhHFzwIg3PnvasBFKwUp5hB3/cMr3p8jaY9LEqsQJ9zielGTJ
	 QX4rTfgStmDnLN9/AVMcPkMkbw4MQ5VvPuPpGWffdqMPpiDBLUjEzxjCi4E+y0DasXr+M
	 rKT5Ja3DGhRc8C4/cD9b0G3JDmzBdRLxTzqUhhBxzc54onssEeepN/zda0SgCXmekkgQB
	 ty7Kha+kFq4cmLAL1pUi7sHiXBa30KwqrK5ioyDIZFWxxgXGVro8NyigaJzp/lFFCqjj+
	 KTRiux4+qaibKuo1GvOxrqFDLT+JdyXEL9s2ZX7rBGU6zpdzfFaTCrwGGeGk+GM3YCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OPOBsQjP;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0413606A320
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 22:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0413606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OPOBsQjP
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1655b89d2so70010a12.0
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 14:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797459721; x=1798064521; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PB2pE3JnNZkXEMgq2XJtNgDbAeg2IjmhH4iU8xQatbg=;
        b=OPOBsQjPg7OZGLBgjou+v6AXWjVNL8VFfQO14XAgZwAtJnoLjKjK5iIg0XgKvjLBU7
         strTYyMej1tnrM/EB3UvJFT+zFtknSGAUWJ4P/H966OU/NHxY8wnMSxaKtLiZBdMm6wp
         TQbZJDu5WC8fRQ7LQnvinwn5itEbbY59/pp3MUzY7g0HK/owjap5f38aanPIEb5TipHu
         cPVuJhN1JamvVPX+rFmYeX4bcoO3CZaZgOIDG9tfkCcB91WkgogvRKyXZ8+Pm8MaFSHj
         BrmhmOvyumMezZAxctv+sb+nUOSjqk5CJcD5gGwl1A9RaYnvnAcTWm/PBxuAThvCIz82
         RvKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797459721; x=1798064521;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PB2pE3JnNZkXEMgq2XJtNgDbAeg2IjmhH4iU8xQatbg=;
        b=dFdWJKGAMeT5wsnbUvk6oZ4Eb8ox/wxTOI3Cc2bJvAjGNcxblD+Na01KScJuJ5TPYB
         r5GoLsdfYUH9OeT1gLBGKMFaUU8RFqcglbrQ0YaJ1ytO4EXw8txZfnd8GQQqM9j7UmzC
         dIXCTgnRd4DqYDlxX0QLg1mHjo3xkg8epugphm2ZICmfDBSGYq1ZokgM/ImXmyx2uqyl
         4NIGZITErx3d6ghpBqGxMVVK/xlJN2VU6KX6D+QGY2hW5z18jSGiE18kb3Lia++1lW9F
         n1IlAjKtQQPNMCMiRfKIcf8QL6JT1L+PXm00rXfyDDjnYh3ml//aJgNNTD0ShRD58tf1
         V93A==
X-Forwarded-Encrypted: i=1; AL+hErE5vl8xP4pRdTSMIUtTiaMgw3ZqnsO7xVcoihYKizF5Ag3wrOFsnoCx/3TicK/2G17ky58=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaAvEUJ4S7kHcbOkHuOaT7i3wecgkrN58unV4epoAr86KuBv4r
	mfblJsuLeAlNE5FJcuGkczeiRxKe1J7w46CAUPw5x/QSspqOJh9w62p5hRxRB/GvMrHIlehIgwI
	fHM2j6Q==
X-Received: from plbju17.prod.google.com ([2002:a17:903:4291:b0:2e8:4252:d40c])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:2349:b0:2f2:dc2:368c
 with SMTP id d9443c01a7336-2f51f1b6dfcmr42443495ad.6.1797459721043; Wed, 16
 Dec 2026 14:22:01 -0800 (PST)
Date: Wed, 16 Dec 2026 14:22:00 -0800
In-Reply-To: <sashiko-outbox-257790@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209005902.2515312-1-yosry@kernel.org> <20261209005902.2515312-11-yosry@kernel.org>
 <sashiko-outbox-257790@kernel.org>
Message-ID: <ayMPCA_Q9EQyeYGu@seanjc-mac.roam.internal>
Subject: Re: [PATCH v4 10/27] KVM: SVM: Use a static ASID per vCPU
From: Sean Christopherson <seanjc@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: Yosry Ahmed <yosry@kernel.org>, kvm@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Wed, Dec 09, 2026, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Critical] KVM: SVM: stale freed ASID left in vmcb01 after SEV
>   migration in guest mode
> - [Medium] KVM: SVM: SEV migration vCPU creation fails when
>   fallback_asid is 0
> - [Low] KVM: SVM: svm_vcpu_create() returns -EINVAL on ASID exhaustion
> --
> 
> commit d9f6165e294d302816bbdc6d0c5f63c0adf94706
> Author: Yosry Ahmed <yosry@kernel.org>
> 
> KVM: SVM: Use a static ASID per vCPU
> 
> This commit replaces dynamic per-CPU ASID allocation on SVM with a static
> per-vCPU ASID backed by a global TLB tag pool and a shared fallback ASID.
> 
> [ ... ]
> 
> > diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> > index 3707ba70c801a..730da91665d30 100644
> > --- a/arch/x86/kvm/svm/sev.c
> > +++ b/arch/x86/kvm/svm/sev.c
> > @@ -2035,6 +2035,11 @@ static void sev_unlock_two_vms(struct kvm *dst_kvm, struct kvm *src_kvm)
> >  static void sev_vcpu_migrate_asid(struct vcpu_svm *dst_svm,
> >  				  unsigned int asid)
> >  {
> > +	/*
> > +	 * Free the (potentially non-SEV) ASID on the destination vCPU before
> > +	 * setting the new SEV ASID.
> > +	 */
> > +	free_asid(dst_svm->asid);
> >  	dst_svm->asid = asid;
> >  }
> >  
> > @@ -4890,7 +4895,7 @@ void sev_init_vmcb(struct vcpu_svm *svm, bool init_event)
> >  	svm->vmcb->control.misc_ctl |= SVM_MISC_ENABLE_SEV;
> >  	clr_exception_intercept(svm, UD_VECTOR);
> >  
> > -	svm->asid = sev_get_asid(vcpu->kvm);
> > +	WARN_ON_ONCE(svm->asid != sev_get_asid(vcpu->kvm));
> >  	svm->vmcb->control.asid = svm->asid;
> >  	vmcb_mark_dirty(svm->vmcb, VMCB_ASID);
> 
> [Severity: Critical]
> Can this leave a freed non-SEV ASID in vmcb01->control.asid if a
> destination vCPU is in nested guest mode during SEV migration?
> 
> If userspace puts a destination vCPU into guest mode (e.g. via
> KVM_SET_NESTED_STATE) before invoking KVM_CAP_VM_MOVE_ENC_CONTEXT_FROM,
> sev_vcpu_migrate_asid() returns its non-SEV ASID to the global pool while
> sev_init_vmcb() updates svm->vmcb->control.asid, which points to vmcb02.
> 
> Because this patch removes the svm->asid != svm->vmcb->control.asid sync
> in svm_vcpu_run(), leaving guest mode later runs vmcb01 with the freed
> ASID while pre_sev_run() tracks flushes under sev_get_asid().  Another VM
> can allocate that ASID on the same pCPU, causing cross-VM TLB aliasing.
> 
> Should SEV migration reject destination vCPUs in guest mode (or leave
> nested mode first), or update vmcb01 directly?

The former.  Allowing SEV+ to use nested is silly, and allowing copyless migration
of any VM, SEV+ or otherwise, with destination vCPUs in L2 is flat out ridiculous.
Note, disallowing nested for SEV+ VMs wouldn't help since the destination isn't an
SEV+ VM at the time of migration.

I'll slot this in.

diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
index fd5fecc053c3..cb07f6ae0bce 100644
--- a/arch/x86/kvm/svm/sev.c
+++ b/arch/x86/kvm/svm/sev.c
@@ -2142,18 +2142,24 @@ static void sev_migrate_from(struct kvm *dst_kvm, struct kvm *src_kvm)
 	sev_clear_asid_vcpu_tracking(dst->asid);
 }

-static int sev_check_source_vcpus(struct kvm *dst, struct kvm *src)
+static int sev_move_enc_context_check_vcpus(struct kvm *dst, struct kvm *src)
 {
-	struct kvm_vcpu *src_vcpu;
+	struct kvm_vcpu *src_vcpu, *dst_vcpu;
+	bool is_sev_es = sev_es_guest(src);
 	unsigned long i;

-	if (!sev_es_guest(src))
-		return 0;
-
-	if (atomic_read(&src->online_vcpus) != atomic_read(&dst->online_vcpus))
+	if (is_sev_es &&
+	    atomic_read(&src->online_vcpus) != atomic_read(&dst->online_vcpus))
 		return -EINVAL;

-	kvm_for_each_vcpu(i, src_vcpu, src) {
+	kvm_for_each_vcpu(i, dst_vcpu, dst) {
+		if (is_guest_mode(dst_vcpu))
+			return -EINVAL;
+
+		if (!is_sev_es)
+			continue;
+
+		src_vcpu = kvm_get_vcpu(src, i);
 		if (!src_vcpu->arch.guest_state_protected)
 			return -EINVAL;
 	}
@@ -4909,6 +4915,8 @@ void sev_init_vmcb(struct vcpu_svm *svm, bool init_event)
 {
 	struct kvm_vcpu *vcpu = &svm->vcpu;

+	KVM_BUG_ON(svm->vmcb != svm->vmcb01.ptr, vcpu->kvm);
+
 	svm->vmcb->control.misc_ctl |= SVM_MISC_ENABLE_SEV;
 	clr_exception_intercept(svm, UD_VECTOR);

