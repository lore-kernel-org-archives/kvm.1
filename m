Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236419;
	b=AROy6ckbAvRX1a8ttTqygNNYtjPhhogDlAabZXQ01KnPzbv2grlBEWLl5ZUtkYJUCCYn
	 p/jvpxTIlC+Sq1AfbUEpen7meglx6CPjX5XALZHiPC3IdzuX8aVpdAGGxAdCBOVshsbHk
	 lmFSE42D9tJwEGRjA+0Aca0i9VE/C7w9UvAjHFh9MXV8QdtVeZSyXHZ5FE7juj6400zzp
	 aAxrWgil1qPTthRTC2Cur8J4FRvDW69uyPXPZywxakXJNLNd4OYCqK7/C+TzhKmb3I5Cg
	 1IR8WNdsDa+6W6IDN4u8D07906BpVXnqI/3orpLbAggGy5Gr08ERrIq/T6a8L+zZrnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Am81rvVjWIN+VmmQBAwJDld/ivE64vLDpyD6mtv8FW0=;
	b=wAYR8UnMJLGagtZ1GSmqg3yt6yCPGVl46mRGeMFsilDPgkOdKfH98uxOZb7azs1ykA5t
	 RM44dAGoQ99wNmgGYPxMlD/MpEKbzKx5AinSdY8Fyr9AYUIVvK8cSAliuq9iq4E6muFcE
	 hz3S5xuJ4iObeK9Wv8wn25UkCVqkTCy7Ei4RppqKwLRWuThBtSsa9CnhKqvyboaUgxUlW
	 GjRKYD5e59odoIqMXnfxiIsOFIa4NPuylQKsTsO7TmlKnUEnGVJOf086NfBMGHxQiq+hn
	 aXmoHf+sXsXHbUob3/m1ymxVz4WA31F4MfpP48HKbqTFwEwvv1g/tcQZr69A1lsByTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MxJEr6C6;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B3A606A330
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 08:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17B3A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MxJEr6C6
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so24170065e9.3
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 00:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797236416; x=1797841216; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Am81rvVjWIN+VmmQBAwJDld/ivE64vLDpyD6mtv8FW0=;
        b=MxJEr6C6IbsGtamwFRyyP5R7j3Nq43r5514XOjxiC2H7WlluGeLJsMMhoPSXohefYQ
         GX4BNqwrsPitQyc2qO0tnHZztVXdNIDtdsBmleau1o1B37nkL568e+140iUg++XRCxlF
         8K1qybk9xadMW6DUV6Zk/Adz7KVdgTNijso9nrofOjf+CwuGM4YEM9gZsHEYF9N2yFOi
         11wKQsXl0yOD+AAMPYANxeYOqZnTmK9lpz76bUUqC/IJdkNDxFCamGgAbqJ1FT2p5fdL
         MEJ72VAWvDA7GGmw8qvhmU+HPSAFpzMhzzxhznd5NCby4UYRGLXWNFZtypIynEPL/s5w
         MMJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236416; x=1797841216;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Am81rvVjWIN+VmmQBAwJDld/ivE64vLDpyD6mtv8FW0=;
        b=qgych68ciKQMh9IV5DggD54pIg1/nkVMkrAg/p7xK385yILOAcoR3SkieTh0OVbi/R
         p5E5EvjyFuxksaEsSlcDWLiNfdrjtOj56QOMR35zZSo1D9JI+nOsh6d8sAbdLdxGwdZH
         squ+g/3qUT9gP7pgP21mGLOtld34rSNmRduqIDU9+G9yBEGFe7DyIrK7TCQzMiq7EFgt
         Un2cEFkkF5WyWmwZX6JlCb2WxC3S/AzsI9WoJntlHsyxM7+FjaLWk3ZOFRSvBjYRS4Jk
         2jSA0X5Q7VPIR4VHsnGKwefAKmnVdtH0hiteL5+5cWB/M/kvIwqMTJkdeXRzo0Z9ukkE
         aSNg==
X-Forwarded-Encrypted: i=1; AL+hErF5AflK5RHtXSqK30X+JFdR0gJEWAGZe39UOYB+uX6IyF/G8NHL0WUkjHUjZqRcG4s1f3E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fXEduK9EZTY5+X+oCAznioFJnSvju4zTvZQBPgFMecM9CvsK+
	gcT6ACvC8JWb68QXyOArmXGVozZE5p/UUwLzXU7n7vRh0EijM3XaiK63oWpg3Je/Al4=
X-Gm-Gg: AZFdTZdw7zW9ueBtVgmFYyaaynve4QPR3M0wWpZILEpOPwzsVSrx6oXynV66ZFqmvbn
	z1mjlM1DcmHhxHLnzHFNfAgNRQ2ttf+v1u/TGQMdgqVyrcjVJwDXcvSK0j03nzZlGHNy2Xr438H
	b9gSl/s98h0wWUWwdGt5es4bt05JPNbSD03RGrE+s9qqYF2sopMOhvH/jYvKzGsjfV89g0iOO6k
	35+1BG8Dle6M+fBjMH1Dl3H743OMcTwfhVMY2dbyJhWrolCD6TmsThpWfLwZh+3gtlptTi4dXCq
	CF+2WRyWJPkNqryOt2QvUv1pWFf62n5o7ygQiMPwSAPlwljH9B9V04MZugKd3a2SYbLCflCLCMk
	DVl4soVTK3wJJ3IqxSeU9Q2MaSlNwPu+pSnUS0TGBnUwVvWSBV7KW8g1mRd7iO5tDvroMPhojFp
	LQnrgiNSzDr3hsbzwNKcSCOut2KE+H/uyJifcGJzqUvyBjh2WpNn9vWePaZ/pBOrp7spANDBC5o
	x7torB4kP83iorkq+BSUEuYVx+xvsVBNdNjEjbkny5gxTytwoeJakBuTUaT/cSjpt/71EE9K1EX
	E6BEuiqTy+fpPCO0P7Ar
X-Received: by 2002:a05:600c:83c5:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bc88d50b1dmr69130935e9.24.1797236416275;
        Mon, 14 Dec 2026 00:20:16 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm340366405e9.8.2026.12.14.00.20.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:20:15 -0800 (PST)
Date: Mon, 14 Dec 2026 11:20:12 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	Rusty Russell <rusty@rustcorp.com.au>,
	James Morse <james.morse@arm.com>,
	Eric Auger <eric.auger@redhat.com>,
	Sebastian Ott <sebott@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>, Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 4/9] KVM: arm64: Discard a pending SError when
 resetting a vcpu
Message-ID: <ax-mvMly54-SVYQ_@stanley.mountain>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
 <20261204-double_exception_v4-v4-4-523921511673@pereq.eu>
 <86ld62wre6.wl-maz@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <86ld62wre6.wl-maz@kernel.org>

On Sun, Dec 06, 2026 at 12:00:17PM +0000, Marc Zyngier wrote:
> On Fri, 04 Dec 2026 08:48:08 +0000,
> Dan Carpenter <dan@pereq.eu> wrote:
> > 
> > Resetting a vcpu with the KVM_ARM_VCPU_INIT ioctl keeps a pending
> > SError.  We used to rely on vcpu_reset_hcr() to clear the SError but
> > commit f1ff3fc5209a ("KVM: arm64: unify code to prepare traps") changed
> > it to only reset HCR_EL2 before the vcpu's very first KVM_RUN.
> > 
> > If we reboot a guest while there is a pending SError then KVM delivers
> > it to the freshly booted guest.
> > 
> > Clear HCR_EL2.VSE in kvm_reset_vcpu().
> > 
> > Fixes: f1ff3fc5209a ("KVM: arm64: unify code to prepare traps")
> > Cc: stable@vger.kernel.org
> > Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
> > Signed-off-by: Dan Carpenter <dan@pereq.eu>
> > ---
> > v4: no change
> > v3: no change
> > v2: new patch
> > ---
> >  arch/arm64/kvm/reset.c | 3 +++
> >  1 file changed, 3 insertions(+)
> > 
> > diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
> > index 26081d273408..4b1917b48edc 100644
> > --- a/arch/arm64/kvm/reset.c
> > +++ b/arch/arm64/kvm/reset.c
> > @@ -204,6 +204,9 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
> >  	/* Reset system registers */
> >  	kvm_reset_sys_regs(vcpu);
> >  
> > +	/* Discard a pending SError */
> > +	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
> > +
> 
> It isn't obvious to me why that should be the case.  SError can be
> level-triggered (see R_KTWMT), and therefore keeps being asserted.
> I also don't see a requirement in the architecture for an SError to go
> away, even if it is edge-triggered (as it would when it comes to the
> memory subsystem).
> 

This patch is not based on testing, it's just that I was looking at what
should be cleared and took a maximalist approach.  The specs say this is
implementation defined in:
https://documentation-service.arm.com/static/6abbf41c6db85c5e6614c06a

R_KTWMT
  When any of the following apply, an SError exception behaves like an
  edge-triggered interrupt:

  • The SError exception is due to an External abort generated by the
    memory system that is taken asynchronously.
  • FEAT_DoubleFault is implemented.

  Otherwise, it is IMPLEMENTATION DEFINED whether the SError exception
  behaves like an edge-triggered interrupt or a level-sensitive interrupt.
  This might vary according to the source of the SError exception.

So we could implement it either way.  But I feel like clearing the SError
makes more sense, otherwise eventually we'll want to add a new way to
clear them between runs.  For example, there are ways that a guest could
trigger a crash on the next guest boot on the vcpu which could be
annoying.

[ AI wrote this paragraph ]  Or imagine we have flaky RAM.  A write from
the guest fails asynchronously while the guest has SErrors masked.  The
host takes the SError and KVM passes it on to the guest as a virtual
SError, but the flaky RAM took down the VM.  We reboot the VM but it has
to reboot again to clear the SError.

The only downside of clearing the SErrors is that if we have a device
which is continuously failing then maybe we'd want to keep that.  But
in that situation, hopefully, the device would trigger a new SError for
the new boot.

regards,
dan carpenter

