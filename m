Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070354;
	b=nGavo9A8itb5/Y5P/IGTJq2E81dD0Z7JP42yj1OcXB9ZUBYSjAIC31UFLQO58I3tbMRD
	 Bf8LzM+5kIS7e8LIcfHzWHk3KvgIEM95aiisdd+9qd2lK9VL3f6L0c3sbQJ1OBPTBOy6J
	 WiN95pJS6hsQJCvDv51wJNR0IR3khsYzH4Xsj2k39rxxRcqNhTwdDqNcCQ62LEWCKUdY8
	 AXgaWn77ZTrXC/RXELEBEoQ4fAKsNL9sEHKEranhjtQWEJtc+SNJmSZ6nyjIMOz12KUVJ
	 Rumy63o4OggUrlYKoXTrjnEt8LDXFW/94R3rgxGK+HqVytUqeGbhPOtPPHv2/acigyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070354;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=pJPy74PVN2Ws+DaHDcZ9aDTT/uc6p4EFHvNrzDFXxDA=;
	b=XHb7U8UytL1uAyCOvO1wR4WaETMNfgyrYIyGN3xZANpFWyGRnabaqp+1+BQnGyHa2sbN
	 yKJWsBDyIyVog40riEeJgdVq/mXDTNb1DidzaAyfCJJyUEjm5vKXH21vzv0PW4WZyJgkm
	 SWCDECfy+XGXLLlV6CtKAMBcBxgejPbIaJpaPGeOw0nOkMkor11HfDpvxqUGUxQgl4sOJ
	 oVPvpo37xjJughFZ8CZekZu3aaY5G5yqR08qzijefsv/jYM71aHZGJLq4hru5cVfWdD6N
	 tiNR1SIAoqjHQ1Bt/BVTaBTrUP3buaw4d8c0ftA9jlXBXizixLW9Kg+kSfh5JJ992OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AbjCVTSW;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B745E606A327
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 10:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B745E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AbjCVTSW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797070353;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pJPy74PVN2Ws+DaHDcZ9aDTT/uc6p4EFHvNrzDFXxDA=;
	b=AbjCVTSWiAyVN8/x94dWATJuDdJyCUyfWC+O/bKbjBy7BwS0JTMpyofCwcwf4jRDE0+Uxg
	vaF/2f9MAbhU2TpfLGY9uZLRKp3mHk8XP5Squmb7KrtQ8JvB0gaFbrIyZ5veCCCvm9RT7A
	inLJA0eSgfsB9/aq9ScJx4gJAMIlUEM=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-223-uG5jysK3OZCkJ3g6i19pow-1; Sat,
 12 Dec 2026 10:12:29 +0000
X-MC-Unique: uG5jysK3OZCkJ3g6i19pow-1
X-Mimecast-MFC-AGG-ID: uG5jysK3OZCkJ3g6i19pow_1797070346
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8B8C7180044D;
	Sat, 12 Dec 2026 10:12:25 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 490011956086;
	Sat, 12 Dec 2026 10:12:18 +0000 (UTC)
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
Subject: Re: [PATCH v13 09/26] KVM: x86: Stop TSC catchup when a frequency change no longer needs it
Date: Sat, 12 Dec 2026 11:12:15 +0100
Message-ID: <20261212101216.1371833-1-pbonzini@redhat.com>
In-Reply-To: <20261111180922.4177927-10-dwmw2@infradead.org>
References: <20261111180922.4177927-1-dwmw2@infradead.org> <20261111180922.4177927-10-dwmw2@infradead.org>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

On Wed, 11 Nov 2026 10:09:05 -0800, David Woodhouse wrote:
> From: David Woodhouse <dwmw@amazon.co.uk>
>
> On hardware without TSC scaling, KVM_SET_TSC_KHZ with a frequency above
> the host's puts the vCPU into always-catchup mode. Nothing ever takes
> it back out: a later KVM_SET_TSC_KHZ restoring a frequency within
> tsc_tolerance_ppm of the host's, where no scaling or catchup is needed,
> leaves the vCPU paying the catchup overhead on every clock update for
> the rest of its life — and KVM_HC_CLOCK_PAIRING stays disabled, since
> it rejects always-catchup mode.
>
> Clear the pairing whenever set_tsc_khz() succeeds with a frequency
> which does not need it. Only that pairing: tsc_catchup alone also
> serves the unstable-host-TSC compensation in kvm_arch_vcpu_load(),
> which must not be disturbed.
>
> Fixes: cc578287e322 ("KVM: Infrastructure for software and hardware based TSC rate scaling")
> Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
> ---
>  arch/x86/kvm/x86.c | 15 ++++++++++++++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
>
> diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
> index 0b3b04a156da..1d4b66257b35 100644
> --- a/arch/x86/kvm/x86.c
> +++ b/arch/x86/kvm/x86.c
> @@ -1031,7 +1031,7 @@ static int set_tsc_khz(struct kvm_vcpu *vcpu, u32 user_tsc_khz, bool scale)
>  	/* Guest TSC same frequency as host TSC? */
>  	if (!scale) {
>  		kvm_vcpu_write_tsc_multiplier(vcpu, kvm_caps.default_tsc_scaling_ratio);
> -		return 0;
> +		goto clear_catchup;
>  	}
>  
>  	/* TSC scaling supported? */
> @@ -1057,6 +1057,19 @@ static int set_tsc_khz(struct kvm_vcpu *vcpu, u32 user_tsc_khz, bool scale)
>  	}
>  
>  	kvm_vcpu_write_tsc_multiplier(vcpu, ratio);
> +
> +clear_catchup:
> +	/*
> +	 * A frequency which no longer needs catchup must also stop it: a
> +	 * previous above-host-rate setting on scaling-less hardware set
> +	 * the always-catchup flags, and nothing else ever clears them.
> +	 * Only undo that pairing — tsc_catchup alone also serves the
> +	 * unstable-host-TSC compensation in kvm_arch_vcpu_load().

	/*
	 * Pfew, the frequency no longer needs catchup, reenter the
	 * sane !vcpu->arch.tsc_always_catchup mode.  Note that
	 * temporary catchup due to unstable-host-TSC compensation
	 * (tsc_catchup == true, tsc_always_catched == false) is
	 * not affected.
	 */

Paolo

> +	if (vcpu->arch.tsc_always_catchup) {
> +		vcpu->arch.tsc_always_catchup = 0;
> +		vcpu->arch.tsc_catchup = 0;
> +	}
>  	return 0;
>  }
>  
> -- 
> 2.43.0

