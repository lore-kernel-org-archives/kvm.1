Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067380;
	b=cowqOeBDjCUgSFi3YruYZ6HBUbzhruDTEyW6LGYq+yc+zfJSn7gMliUOOT0V2QefKyUv
	 D0G8Kk/ybif4p8YdLzynGKTSSLNVXQRYCorkknqMmJ3LlarHN0OQHeIOM8+zNY6zt8dlh
	 etMqd5ivBs6aBdtniz71+23xHwIUqqCgLdVSox+xy0OthVhGdNDgfobPgDtHGjOKqBDDI
	 YKEVhS85SJmYi90i5yBmftkwyAbn6OtQo4RSQIAN8pP7g5dm6hyaGjKgoe3gvDC0wmF+8
	 2PgZ1kwB1TvR1mnbtH83NAHMe1d0PsCHTxq6HVbW7zSaffZS5D2XqF6Lhewx1iPzwuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067380;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=CD+kZZCc+eP8ujGkLr6nNB64bUZ5XpnIFSjTX5M1ioc=;
	b=jn7z9uUwTrSe7gcerBZkLMrdg1LaCdrvNWBpTVRw0anSzN94gDTfuI+Bw+2WIdos92fc
	 bN9Zh/DMnJK9nOO4q+h5WfidnAAK+TJhmKJ+Yfo/2I+COqHsR4ycwv6UYFOQJh8o65EsC
	 vZkX3iQxkcbrlfK7zm+1vheu5xPBIzy2OtS47iUaEW6aJ9HYgVFvULi6ZcvIKSp5LFN+u
	 HDsYkjWpYfwdSW510mFhv+DN4Dxj8FiBRaUsUhRKgTPjuRcVDDHEwOWKbCAbnYzCXiZDz
	 FYSY1nduFm/9VTt8BsN0Wm52YWe6ppxPD2dg3OrAJJd0Osry4Zl1lVa7LxcmJ5tmk+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QbRHgwhk;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425EB606A327
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 09:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 425EB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QbRHgwhk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797067380;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CD+kZZCc+eP8ujGkLr6nNB64bUZ5XpnIFSjTX5M1ioc=;
	b=QbRHgwhksYSnZHajxFpDyQoBVaHLoEMj/fbF4/6nmudhpGI8pXYBD9lrU+NhZuwBs0amZn
	tFEllKaeiOjLzNLZbC0yj/Rh0VVzNyuZAZLsDgr3AdMg2RsmmD/1RP8RZjxMg+U9iJh/1k
	FvYcOnMk3UvQuLh/jxfO29y3cpr54Bg=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-567-8POl7a-ROUO-Srjv7WyBjA-1; Sat,
 12 Dec 2026 09:22:55 +0000
X-MC-Unique: 8POl7a-ROUO-Srjv7WyBjA-1
X-Mimecast-MFC-AGG-ID: 8POl7a-ROUO-Srjv7WyBjA_1797067372
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A7ED7195608F;
	Sat, 12 Dec 2026 09:22:51 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B3AFE1956086;
	Sat, 12 Dec 2026 09:22:44 +0000 (UTC)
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
Subject: Re: [PATCH v13 02/26] KVM: x86: Kill last_tsc_{nsec,write,offset} fields
Date: Sat, 12 Dec 2026 10:22:43 +0100
Message-ID: <20261212092243.1348055-1-pbonzini@redhat.com>
In-Reply-To: <20261111180922.4177927-3-dwmw2@infradead.org>
References: <20261111180922.4177927-1-dwmw2@infradead.org> <20261111180922.4177927-3-dwmw2@infradead.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

>  	}
>  
>  	offset = kvm_compute_l1_tsc_offset(vcpu, host_tsc, data);
> -	elapsed = ns - kvm->arch.last_tsc_nsec;
> +	elapsed = ns - kvm->arch.cur_tsc_nsec;

This patch would then be partially undoing the change in the previous one,
but by moving here

	u64 tsc_elapsed = nsec_to_cycles(vcpu, ns - kvm->arch.cur_tsc_nsec);
	u64 tsc_exp = kvm->arch.cur_tsc_write + tsc_elapsed;

you share code between the "detect synchronization" and "synchronize"
branches which all but makes sense.  And...

> -		 * If synchronizing, advance the reference point to "now"
> -		 * so the matching window slides forward with each vCPU.
> -		 * Extrapolate from the generation's own origin: 'elapsed'
> -		 * is measured from the most recent write, which lies on
> -		 * the generation's line only for the first matched write.
> +		 * If synchronizing, extrapolate the generation's value to
> +		 * "now": the matching window slides forward with wall time,
> +		 * anchored on the generation's origin alone (a matched
> +		 * write no longer updates any stored reference point).

... this comment does not need changes compared to the wording I gave
in the previous review.

Paolo

