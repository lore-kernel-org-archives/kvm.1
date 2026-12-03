Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318914;
	b=jkdM6wHLiF9IpBbJ99bDfdsaH6mctDwQWqy09JbIz23A5uE/Zop/Toni3g0/DSmKeqH5
	 iwSyNxbZzuEYh9h8ITtjMkQ8zoLR0oeNaKIr+y40CNjbqik7iBLhmD1lFTGVcs8G7NHLE
	 wdHszE550O66aAwzIYWIj9E6+bytHiiFXj2le83NGsm9MLKYLoJALVRbSvlN5+A8Uv/4Q
	 2HBIfehTI5VP8WjSzSmpaKjw7+pACxlecuFhfv4kAsdncxHYAiNx1MMCecPru02Q5Hz+J
	 XNwgQGMWOo1gU6fDOjzhqulQqlGXY0DJW9OrnoIEWY2ymTNEpq3TLRArWWxC2wycCYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=YT9KCcAAtzS2RCWjTXbz9k//YKav85BeXdw/ErREWhw=;
	b=ezPr0NYByTQbGJEtQC7t1M490DxuqwMxFbf7CINBmKwnpLyNm8OJKfv7K+XK47b02usE
	 LiUoY0sF1mllZRqX2Z1N9RHRxMwwB4ZhlpI4oxurNYAc5+QUNNu3BH37SX3PAhvJPtfWl
	 43IJnAn7lsp7ssNraylFhv9f8KJJUiwhYTHOfnfm5PEZNT172njbiM2LIxX8a7LvRPAC0
	 X42wbq57le8IdOAG8K8m9TL56T1us2h9btky6N/TXwoN1R0XZS9lNYUMQUMK/aDO5nhaJ
	 iBKQM0fR8LBtsdBrA7javU/KCjvDKOnVcjstSTabm15Rx3ap8wFn1k2lj3Zd2pBOdfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JvdoDvdq;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF205606A32C
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 17:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF205606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JvdoDvdq
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cde75c957a7so852273a12.0
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 09:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318913; x=1796923713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YT9KCcAAtzS2RCWjTXbz9k//YKav85BeXdw/ErREWhw=;
        b=JvdoDvdqFgeMxZAoTQKmWwwnCKCaKaGDfrgOOCU1iOaHifQjt9HB/xMjXXrnw1yRQt
         P6aQR4dWJ/8ACrgSljLJNJPVVcLuAyWg8whqLhwE5HA+PYJ4ZxY04VkhJBxowwTwOld9
         ZjlvP3alhcnA94JJLM/vCn4k1rLRc720PlmFtMy1S2eJCF94I0gPfNjRXT6LChIFrnD3
         ky0UFcknMIExnrjykHAB1q25Q6pWLNrjNej1K6sFUPNCoPcG00KfLxqhhdlPWVAZKc9U
         R/S6BtU0z0ldndk6Jiz9N/ELbPl4Ff/gq51sfa/19neOaAltqmd7dOZM8bTQ4gYN7pTf
         qVCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318913; x=1796923713;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YT9KCcAAtzS2RCWjTXbz9k//YKav85BeXdw/ErREWhw=;
        b=n7cak6Cp38/dzA9wHUk1jjR4ACcPgAAANc3VQ9wWlS4oUMbr3OFEZ5d15TuERO1pn7
         ewCzuXrzXuYpkdHLYCVJw+tmmgmJSdOGetD8zIvwJsVhsZYaXX+CnK/zDYZ5aEq7wVtO
         pRBzmUvNRGOpCzKIQ2Jtx4YS59Zn/Gw6gOKvW4dd3pqXikz9CP2axE+73tXreUP2crmy
         lQkq8FccPWcF4wquflnKyMXUrHiZcNkpon3DY6M4jGBja0H0clBMYGt8oHW05I/K/1w0
         TJxjdridqPN2/9hgLfUYzhqL4WRphLRowi70z4+L17A0U2LY32z83TdesX7oWqmGvVZT
         4BRA==
X-Forwarded-Encrypted: i=1; AL+hErGi3QtEDzCDLE8dYGjyYDfxfR3BQoK2jdX096uT6wmjZOL0MkkyPvBvkWEmYAbkHe+G5tg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QvVX5bfZkJEu65YW56nxKM036NBHy+ij/Za53XHizFOLsK3ev
	z/VTw4w+n4jbJ0WkI4nPpbbHWdN58uwV/luUHMTBSoFC0gSn9frzUUxqnYvr4tSUd7OS3Kchq4r
	anhqS3A==
X-Received: from ploq7.prod.google.com ([2002:a17:903:1aa7:b0:2ee:11d:7853])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e891:b0:2f1:8fcd:80e5
 with SMTP id d9443c01a7336-2f19717fcfbmr22998765ad.27.1796318912947; Thu, 03
 Dec 2026 09:28:32 -0800 (PST)
Date: Thu, 3 Dec 2026 09:28:32 -0800
In-Reply-To: <CAO9r8zMTVS+8SroFTemKR4V35zCE6HumtyBdpk_E5WDdHDKKfw@mail.gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261117210934.7765-1-seanjc@google.com> <20261117210934.7765-5-seanjc@google.com>
 <CAO9r8zMTVS+8SroFTemKR4V35zCE6HumtyBdpk_E5WDdHDKKfw@mail.gmail.com>
Message-ID: <axGmwGmzPFutbKHD@seanjc-mac.roam.internal>
Subject: Re: [PATCH v2 4/5] KVM: x86: Consolidate nVMX vs. nSVM logic for
 loading CR3 on nested xfer
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Stefan Teodorescu <fane@google.com>, Sashiko Bot <sashiko-bot@kernel.org>, 
	syzbot@syzkaller.appspotmail.com, Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026, Yosry Ahmed wrote:
> On Tue, Nov 17, 2026 at 1:09=E2=80=AFPM Sean Christopherson <seanjc@googl=
e.com> wrote:
> > -/*
> > - * Load guest's/host's cr3 on nested vmentry or vmexit. @nested_npt is=
 true
> > - * if we are emulating VM-Entry into a guest with NPT enabled.
> > - */
> >  static int nested_svm_load_cr3(struct kvm_vcpu *vcpu, unsigned long cr=
3,
> >                                bool nested_npt, bool reload_pdptrs)
> >  {
> > -       if (reload_pdptrs && is_pae_paging(vcpu)) {
> > -               if (nested_npt)
> > -                       kvm_register_mark_for_reload(vcpu, VCPU_REG_PDP=
TR);
> > -               else if (CC(!load_pdptrs(vcpu, cr3)))
> > -                       return -EINVAL;
> > -       }
> > +       if (reload_pdptrs && is_pae_paging(vcpu) && nested_npt)
>=20
> Check nested_npt first like kvm_nested_load_cr3()?

Hmm, sure.  I wanted to keep the ordering of this code, but that's more tha=
n a
little extreme in terms of not introducing unrelated changed.

> > +               kvm_register_mark_for_reload(vcpu, VCPU_REG_PDPTR);
> >
> > -       vcpu->arch.cr3 =3D cr3;
> > -       kvm_register_mark_dirty(vcpu, VCPU_REG_CR3);
> > -
> > -       /* Re-initialize the MMU, e.g. to pick up CR4 MMU role changes.=
 */
> > -       kvm_init_mmu(vcpu);
> > -
> > -       if (!nested_npt)
> > -               kvm_mmu_new_pgd(vcpu, cr3);
> > -
> > -       return 0;
> > +       return kvm_nested_load_cr3(vcpu, cr3, nested_npt, reload_pdptrs=
);
>=20
> We dropped CC() here. Do we also want KVM_BUG_ON(!reload_pdptrs) here?

No, the KVM_BUG_ON() in the VMX code is there specifically to guard setting=
 the
failure code to ENTRY_FAIL_PDPTE.  To keep the CC(), I'll squash this (plus
an include of trace.h in regs.c).

diff --git arch/x86/kvm/regs.c arch/x86/kvm/regs.c
index cd4ddda44c40..5d298793b7ca 100644
--- arch/x86/kvm/regs.c
+++ arch/x86/kvm/regs.c
@@ -209,7 +209,7 @@ int kvm_nested_load_cr3(struct kvm_vcpu *vcpu, unsigned=
 long cr3,
         * or are read from memory on-demand (NPT), i.e. aren't loaded here=
.
         */
        if (reload_pdptrs && !nested_tdp && is_pae_paging(vcpu) &&
-           !load_pdptrs(vcpu, cr3))
+           KVM_NESTED_VMENTER_CONSISTENCY_CHECK(!load_pdptrs(vcpu, cr3)))
                return -EINVAL;

        vcpu->arch.cr3 =3D cr3;
diff --git arch/x86/kvm/vmx/nested.c arch/x86/kvm/vmx/nested.c
index 589bd8db30c4..95cfef17010f 100644
--- arch/x86/kvm/vmx/nested.c
+++ arch/x86/kvm/vmx/nested.c
@@ -1224,7 +1224,7 @@ static int nested_vmx_load_cr3(struct kvm_vcpu *vcpu,=
 unsigned long cr3,
                               bool nested_ept, bool reload_pdptrs,
                               enum vm_entry_failure_code *entry_failure_co=
de)
 {
-       if (CC(kvm_nested_load_cr3(vcpu, cr3, nested_ept, reload_pdptrs))) =
{
+       if (kvm_nested_load_cr3(vcpu, cr3, nested_ept, reload_pdptrs)) {
                KVM_BUG_ON(!reload_pdptrs, vcpu->kvm);
                *entry_failure_code =3D ENTRY_FAIL_PDPTE;
                return -EINVAL;
