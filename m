Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067116;
	b=H0ByUI8h+17s6pNItGnYCzQDLJJUmhoI0dUAyxNy4ttgtqXAVNiaeAODX8MozTjw46v8
	 uxqxwEqKgcMujORIHT3RoCgFmpii2GoLliVCSPX4ZnVq9z9pgHG40B1wvtwO28YXy/DO3
	 UzZOAVFjQtiDSk9AmbtkDtuTqo+IBQ3jMN1iGrCK4vFOauNBBpufL3GGs4n6tKqweNvl8
	 i6/TByYWSj3XmEMkze8Yq7CL5GAChCOXMhTwuVQXAky/qNWJgZVFfPOFw8tHs7/RSt6dY
	 WO+0cKavWvJfM6AZHT+PgRLkXplqttfgopvzYtFiFSemBLetAdj66SOGQfC9Vvq0Orw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067116;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=K8frtaeVFAYavLiHfT8WZFYkzxGSfMh3wBq0HcWQnF0=;
	b=cmbC/8aaeUxHfvHKscj/1zPgZGUyvaY+qjdwjK+ky9nUoKdgyxiy1kFSb4TNkfH0unjF
	 iNKZPfx4ljiaLzv6JeFMkqnVSLU/NeLKjacmQigqcQLeWE9LXWRD//UtdzUuOltMDPFlO
	 pQw6mHtH1lNmVnFaiSzFWrcKdeHbkI8A9o2H9laoLdqznxRrx21xnM5UIgMT2mC+LYg4Z
	 dbCRn9dZlzUUrzizoqzJkcGmDPIDeFxn7xvS3bDFXN3z58T9unPe2DGS5QmjAmejnayYp
	 /oKGUIa6UHOCvprJ6E5dKkIqYo/8QFPUVcQdguDyf9+SL1jc2hAznMLXZRuvq39/jow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AwWNALHh;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73140606A327
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 09:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73140606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AwWNALHh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797067115;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=K8frtaeVFAYavLiHfT8WZFYkzxGSfMh3wBq0HcWQnF0=;
	b=AwWNALHheLU1z9I2eXmTHvJgbHxIc+QFk8lKam3INktHxj5eyiQWa0H2il9rhpOD/gMF/1
	qerqLMqxT7RrCmKRwKxPWqH358OMHNKMRwKeFiU7QoNmfleeEvHHo+3hJoCQMwkPNwdu65
	N2SaDGUOYMMnHqK0oi4F0glqL+Rce5k=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-668-W58oi2p7MiORqIEYMyxTKA-1; Sat,
 12 Dec 2026 09:18:27 +0000
X-MC-Unique: W58oi2p7MiORqIEYMyxTKA-1
X-Mimecast-MFC-AGG-ID: W58oi2p7MiORqIEYMyxTKA_1797067104
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 047EB19560B4;
	Sat, 12 Dec 2026 09:18:23 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D55A2180047A;
	Sat, 12 Dec 2026 09:18:15 +0000 (UTC)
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
Subject: Re: [PATCH v13 01/26] KVM: x86: Improve synchronization in kvm_synchronize_tsc()
Date: Sat, 12 Dec 2026 10:18:13 +0100
Message-ID: <20261212091813.1346141-1-pbonzini@redhat.com>
In-Reply-To: <20261111180922.4177927-2-dwmw2@infradead.org>
References: <20261111180922.4177927-1-dwmw2@infradead.org> <20261111180922.4177927-2-dwmw2@infradead.org>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On Wed, 11 Nov 2026 10:08:57 -0800, David Woodhouse wrote:
>  	if (synchronizing &&
>  	    vcpu->arch.virtual_tsc_khz == kvm->arch.last_tsc_khz) {
> -		if (!kvm_check_tsc_unstable()) {
> +		/*
> +		 * If synchronizing, advance the reference point to "now"
> +		 * so the matching window slides forward with each vCPU.
> +		 * Extrapolate from the generation's own origin: 'elapsed'
> +		 * is measured from the most recent write, which lies on
> +		 * the generation's line only for the first matched write.

Ok, the last three lines are the ones that caught me.  Let's
move elapsed just before "u64 tsc_exp":

		u64 tsc_elapsed = nsec_to_cycles(vcpu, kvm->arch.last_tsc_nsec);
		u64 tsc_exp = kvm->arch.last_tsc_write + tsc_elapsed;

and here:

		/*
		 * If synchronizing, advance the reference point to "now"
		 * so the matching window slides forward each time a vCPU
		 * matches the current generation.  
		 */
		u64 tsc_elapsed = nsec_to_cycles(vcpu, ns - kvm->arch.cur_tsc_nsec);
		u64 tsc_now = kvm->arch.cur_tsc_write + delta;

		offset = kvm->arch.cur_tsc_offset;
		if (kvm_check_tsc_unstable())
			offset = kvm_compute_l1_tsc_offset(vcpu, host_tsc, tsc_now);
		matched = true;
		data = tsc_now;

Paolo

> +		 */
> +		u64 delta = nsec_to_cycles(vcpu, ns - kvm->arch.cur_tsc_nsec);
> +
> +		data = kvm->arch.cur_tsc_write + delta;
> +
> +		if (!kvm_check_tsc_unstable())
>  			offset = kvm->arch.cur_tsc_offset;
> -		} else {
> -			u64 delta = nsec_to_cycles(vcpu, elapsed);
> -			data += delta;
> -			offset = kvm_compute_l1_tsc_offset(vcpu, rdtsc(), data);
> -		}
> +		else
> +			offset = kvm_compute_l1_tsc_offset(vcpu, host_tsc, data);
>  		matched = true;
>  	}
>  
> -- 
> 2.43.0

