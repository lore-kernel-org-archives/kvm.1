Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070523;
	b=kk7qmvxR78pkuWtdcqtaSRDjBPLd0cyKeIPOlUduIVeHDRUL8Qv3CTNRouLneqXJnQZx
	 jG1YosTgKAXDu1yMGH9n3tx58tCCHLj4PdVmwbUO+sXcRKcHABrkMNmkbJz33akJeIUfv
	 873kNELdabDLS7JAqNW1u2EKVBG7jexv909zmD8JpEX2Nevc5Oik1Vw1HmZMVnQKoETvu
	 gMWgzyphGHIY0Fl/K0n4+Vh3jQr8tSA/dDhcyoQZWKQioaK6XothcM59C3mKq0GDmCp53
	 wn4O93ldrxZgiBBh5k8SDlLLzobxTxX7gtsOCObN+eEc9KKTV7bNYYyCKfvQORd/N1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070523;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=FyH/iywsG8yHO2py4IOY7bW3xzRTM0qyCngXVxA2B1Q=;
	b=uPIptPMvixoSKaQHatUJ0/TRhbq7e0SQSTy4B6G/8XzGd8udFR9gm2iwuxTa6SQI7pCM
	 whprzV35XAz/f2htJcQwBlday4ToeCMBQ/T3hfA3VcPbBwevLiXQ6PoT80IM1pCvIY+hm
	 lX64DXevdvwmdjRoNHPhXR8B1eGNWrigmwTrkUtlzPia1L8Z0udVapnBDDsZ/EM7nu2hQ
	 ud/IAbe7ABFuh7RsiVFodjXH05N+BvouVQSe2Zt09x14j8hgR/uqJAUXo8Ofh7OlJfyWO
	 9kRJbkA9BODJQi1Yw4JBp3VaoMpuVBzLDEkS+OIGbYXiiXSui8PHjcKGU8IowiTMaJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fQjvi2SL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD94C606A687
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 10:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD94C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fQjvi2SL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797070522;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FyH/iywsG8yHO2py4IOY7bW3xzRTM0qyCngXVxA2B1Q=;
	b=fQjvi2SLv0o+ZdTISGIT4Xc+M17jiEt18bDR8g4bCpjcP5oEkU8iOih10Kznejm34sXgCc
	viWLXkCHy59qXaT6HyLRCFfXTb4w721pKXumMkIuTJonOYpj/m68Cl1Cib3b+Mtir0gRsK
	b2kO1nre/ULFXtRuRwXftPPY3/HuOKY=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-463-WGvzMWq2PVmOe-MLMSgDtA-1; Sat,
 12 Dec 2026 10:15:18 +0000
X-MC-Unique: WGvzMWq2PVmOe-MLMSgDtA-1
X-Mimecast-MFC-AGG-ID: WGvzMWq2PVmOe-MLMSgDtA_1797070515
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A63F2195608E;
	Sat, 12 Dec 2026 10:15:14 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id EE498421;
	Sat, 12 Dec 2026 10:15:07 +0000 (UTC)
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
Subject: Re: [PATCH v13 10/26] KVM: x86: Re-synchronize TSC after KVM_SET_TSC_KHZ
Date: Sat, 12 Dec 2026 11:15:05 +0100
Message-ID: <20261212101506.1373079-1-pbonzini@redhat.com>
In-Reply-To: <20261111180922.4177927-11-dwmw2@infradead.org>
References: <20261111180922.4177927-1-dwmw2@infradead.org> <20261111180922.4177927-11-dwmw2@infradead.org>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On Wed, 11 Nov 2026 10:09:06 -0800, David Woodhouse wrote:
> The arithmetic corners — a tuple sampled just before a sibling opens a
> newer generation, the wrap-safe matching window, the zero clamp for an
> unrun vCPU forced onto a younger generation — are documented where
> they live, in __kvm_synchronize_tsc_at(). The virtual_tsc_mult/shift
> pair is still published non-atomically, exactly as it always was. A
> KVM_GET_CLOCK issued before the resulting masterclock update is
> serviced still returns the correct time: the masterclock snapshot is
> self-consistent, and the ns it yields is independent of the guest
> frequency it encodes.

This is 1000% Claudish.

+	/*
+	 * Setting the current frequency again is a no-op, as documented
+	 * — unconditionally, including a frequency the hardware could
+	 * not honour at vCPU creation (which commits it regardless):
+	 * re-running set_tsc_khz() would turn the documented no-op into
+	 * -EINVAL.
+	 */
+	if (!init && !freq_changed)
+		return 0;
+

And this also makes me want to puke. :(  I cannot even parse it,
sorry I can't be constructive here.  *When* could the frequency
be such that the hardware could not honor it, and what does it
mean to "commit" it?

Paolo

