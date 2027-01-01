Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815860;
	b=JpCHCXPk4vthvoUB0sKs1AvskdUVYgRoy1KxhNiuq82ijypROLOcbsTld2rR87c1jVb3
	 qpn6RpOQIlzRo8qEZKoeLTykcK7RBzBA/OS2KWp5SoeIWBaPfxrlTtURTSi5jOX41uoMd
	 Mi/JTNZ/qdS8nqIqog6V5y56fADvmXDf3fPI6PKwxVFjc9KbjXAiI+D5oHMaNc+yjIWHy
	 xuDpRjTLTcsCSt0d3tDNKsXfy62Fwyr7gUNwSyQoq9P622KoehR4d6XMlbGLDTp7Dmgic
	 H0t67nH4GvFUeP5JA6CyjRcEm+P1qPMblYZlTaR44yY5/NRB7pm+h96S0IVilM59srA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815860;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=VYGYpSpQ6i/e21qOwzWRTm69iG7/e3vhSqbVNOClxjk=;
	b=LxguaBkbtSpfD6Ol4DTPWn+mFwMMQ+UBv19EcZ+eiuVSoN3CVn7AEI5tPTlKAStbS93p
	 IqrqTJg8RYVfuMRDUehXGA38+BblCMsYR707rlrhG9ZzDL3AM8sLX3geZHkaOTKlILC8z
	 FsbAPzl/yJjLSzkvBpC85KFKH20vuV+SmzvJFy9T0m3FU4e8aZZsoSRvrn22GQVFDp7pb
	 19GTqkzdDd6+WwKrfUFMVUZFiBvzPbYBxjPaQzKu6tbq3bn5LWmuPdVK15bFNj5gjzoNg
	 cHR8MSa2Pu45zkdP2H4dLDXsOpGrBVNKO2YaVWPh5bYtbzgucb4jWNWYtm83pHNemmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RCv6mhV6;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E9E606A31F
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 15:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E9E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RCv6mhV6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798815858;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VYGYpSpQ6i/e21qOwzWRTm69iG7/e3vhSqbVNOClxjk=;
	b=RCv6mhV6noPiTrw8Qc9ROK1BMRmLenpFQMoK0kuIJDTAxfEp/kXy80pQHCcT71JBssVLCZ
	Iy2kXIHGR9abE/P/s16/VUDUV142u0KKgNEp5sEGdvxIeq2Akj37pY5qUVSZl5QCazIIAX
	AQ54fD8f1uBB69BFXMDIthA9peoD+vA=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-270-NayavzJ3NLqj2LYN_cJPVQ-1; Fri,
 1 Jan 2027 15:04:16 +0000
X-MC-Unique: NayavzJ3NLqj2LYN_cJPVQ-1
X-Mimecast-MFC-AGG-ID: NayavzJ3NLqj2LYN_cJPVQ_1798815855
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 55B27180047B;
	Fri,  1 Jan 2027 15:04:15 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 075141800642;
	Fri,  1 Jan 2027 15:04:11 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: xin guo <459498995@qq.com>
Cc: qemu-devel@nongnu.org,
	mtosatti@redhat.com,
	kvm@vger.kernel.org
Subject: Re: [PATCH] target/i386/kvm: Set HV_PERF_MONITOR_AVAILABLE when vPMU is enabled
Date: Fri,  1 Jan 2027 16:04:10 +0100
Message-ID: <20270101150410.2264857-1-pbonzini@redhat.com>
In-Reply-To: <tencent_A450AC67B7988B2CC9288F6683A39AF7690A@qq.com>
References: <tencent_A450AC67B7988B2CC9288F6683A39AF7690A@qq.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On Sun, 27 Dec 2026 11:02:51 +0800, xin guo wrote:
> When vPMU is available, set HV_PERF_MONITOR_AVAILABLE (CPUID
> 0x40000003 EDX[2]) in the Hyper-V features leaf.
> Windows HAL checks this bit to select the hardware PMU profile source
> over DefaultProfileInterface.
>
> Signed-off-by: xin guo <459498995@qq.com>
> ---
>  target/i386/kvm/kvm.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
> index 302621f30a..46a945d1e4 100644
> --- a/target/i386/kvm/kvm.c
> +++ b/target/i386/kvm/kvm.c
> @@ -1614,6 +1614,9 @@ static int hyperv_fill_cpuids(CPUState *cs,
>  
>      /* Not exposed by KVM but needed to make CPU hotplug in Windows work */
>      c->edx |= HV_CPU_DYNAMIC_PARTITIONING_AVAILABLE;
> +    if (cpu->enable_pmu) {
> +        c->edx |= HV_PERF_MONITOR_AVAILABLE;
> +    }
>  
>      c = &cpuid_ent[cpuid_i++];
>      c->function = HV_CPUID_ENLIGHTMENT_INFO;
> -- 
> 2.43.7

Please add a compatibility feature, so that machine types up until 11.2
can skip this new conditional.

Thanks,

Paolo

