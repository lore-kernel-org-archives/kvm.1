Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221888;
	b=nBmrWnTWRQpScHhy1ubkHvh1b+NaLvuMsRBhPrTw0V1D3UNL3Yuqc1ZRTS0sG1yIEgbi
	 WF46QiFeShazwTbF38ViJ34J/EiN48bBr3SBcLZYZRYBZ/kOV6eg4/zmuLjZCLN6b1EuV
	 fApOPylirmBoJZd0QX0LKGsP/h4Gknw2k6toeK7yxxAOHxp53x7CFOpQevO7uoVs3g9mf
	 8QBVmHRaXPEXHcEI6sgyNfM4iPDkPmlRX19mF4OUxL/pCGf58IDMwrNkAVfi8NC+UcEjj
	 k6hacRpXib4UXVjkWVnsfTsOSg+PzaCGwzn8UDP/IVCgz9iuKpzQanZiHM6A1bXzaQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3z9GI4I5SVR/3NPngzXdDm19JnBjim/pEdfzA0+bpsE=;
	b=0NTS4N7ia8x/NYFKfC1bHCuQdJocsz6cabQW5m7dedv9tYG34mdVu/hQM4yQirjSlZSO
	 GD2mvmKzdyDICTRX7ofcgfEOycF3JZpt9xroQTLIBFiz/JYAD+1AIgHJQynQPXYiFSqpW
	 /MsTA4PQp2pcvh9ZjIqDu8Ya37Qz24e+1xFvT3b1qLRO67R8Tn7qqVwUYZwALsiMstnfZ
	 b/to9U6wf8P0L1VqHd4QC4zTl0lqaNWNl8KFx16lImoRp0DMm0tmPBuOxOMIu9Xfkp7Ib
	 kKrPN88OwOk0D0BTxayAYkgCNdtzk4+bkkl7tsVrfS4lgo1NbdV4zPzlkEzij8dJmhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=KHYm083k;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5849D606A322
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 14:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5849D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=KHYm083k
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c516a1623d0so1696922266b.2
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 06:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796221887; x=1796826687; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3z9GI4I5SVR/3NPngzXdDm19JnBjim/pEdfzA0+bpsE=;
        b=KHYm083kMBdLc9Ds6Fb7cIdnzaFp+emv4CVyhKKXuEkTMhUElSxepaxzGjYQZA7SSa
         SBp7HWJ8JqfXp9x8A9qU2TSMP26aN4KONvy9Uwd79dW9U11RK3pqVBCvmHLUy3P/XUT4
         nFwFTuyX50/DKDri0KZZPcP9JNSNz//2PAwJr4p18/PodUBFcP0GNIWvuPo+Dl8bddsS
         ImppAbKma4xvCtUQpxpbnbzUWNlBBWYdaxukWbX29a1xns0yAf7PsEfeuAGflpu0+wIN
         CK6XkQN6sdFizQ0LoxLCh30yH9lb4tx/FvNZPyHmWsZgo9041U9eYpHexMsgOHo03u3g
         w2Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221887; x=1796826687;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3z9GI4I5SVR/3NPngzXdDm19JnBjim/pEdfzA0+bpsE=;
        b=wlZUyRtxetcm5SdjysXdDv+DRi9Rl543S5Z4Uk4YZERR6rl7JUCFh8RL3vJF9ZPSsn
         JJ9geei7qbsucIjd2xLn+Wa2Blqtfmg4EfLWlFA68+USivvyraq17/0mELEVrtMC8xSa
         erH36dGb3swKmGATxDkk05pG2kUvL4IKQ8aipv8UKFaXccQ2CxnNaLK3UJqXAxm81HzW
         ZmQFCvaO06AvxZBm42NI0HPSLiejZevuQIQJYqRZthHJffVvQx2AOrZsE5DEw9ji9xwq
         up8Mpm/ke8iABZgaYWHAtahch9j5nNr3XYZ5wTMFcnH79WZV/vjhRV5We2vXCGtL8vji
         oT4g==
X-Forwarded-Encrypted: i=1; AL+hErFY26LoWjhrXKrVVFZnkIf/Ks6huvqwkjao28mcfwunOrdzfLlzwDSmiJ8uh2ELNho145w=@vger.kernel.org
X-Gm-Message-State: APuU4Z80lVEH5cYVIgUmL/SVEZSHSckqtyzCbkYwWtic4ls2Z31aLtaL
	/+L1aHTCaE6UhDZU0Sngo63PMmgxPNHn2so70PvrkuO+ixuXzXh2HsiS8LJej/htbZc=
X-Gm-Gg: AZFdTZe0eRRyVkA5eeNtF41zN3941fEH/h+1pMcD8iLvOJF8AlYiPXBdRcrhj7zC9S2
	sxeKbrRr0XiAdChNwqD4pru8YlJMNUv0si7c54eVO+BqLVOyI0xAFYGypPdHCFer3yPMLL79K8m
	iIk1HyzpoICqMd8DcprQZLWIqQAB+fMIgDzkJj93PGv5O15RT1sm3Gi3LIKa1JSl88iDkS9rV60
	QdPvfDIrmNWfxZWEcu7rqz3rtbUzEGnAbX0ATeAy9JTZE3ocLdiRRSpoXzGs7qEIchdlXj+9Q71
	+6GWZiYvH6reKWDjCwUdvYri3QFyYmeQPtDk8avBKiO7tr9cJL75jDrIotq0nLuUraJQOlON1cm
	CcjsUQKX+ZY8pEEseCF03fJ1Y7ikyy8RqmNG+QNU/8nOhgdOX+8CIqp3vvuzDAxYWyfhVk9Z4yr
	TJaC/oybOHoEBCcgAKJvfKS5j42VXaGMQj7kL/Jz+MZgtk8TACyOAukLHIyk6D7vfaSAC/Y5jjY
	XYCh0HQ7l7JosyMlibUCyiU3c/i35sgOIWVUExiZpiHvsnoHmI2cpcUgypxWXwtY3ZsDL/6HNGt
	hEHRn4baNOBiIljDzH4=
X-Received: by 2002:a17:906:3b54:b0:c50:4b7a:de71 with SMTP id a640c23a62f3a-c513a878fe0mr2682192366b.28.1796221886394;
        Wed, 02 Dec 2026 06:31:26 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3537sm1314323366b.36.2026.12.02.06.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:31:25 -0800 (PST)
Date: Wed, 2 Dec 2026 17:31:22 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Steffen Eiden <seiden@linux.ibm.com>
Cc: Andreas Grapentin <gra@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	David Hildenbrand <david@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>, kvm@vger.kernel.org,
	linux-s390@vger.kernel.org
Subject: Re: [PATCH] KVM: s390: arm64: Drop an incomplete MMIO access when
 resetting a vcpu
Message-ID: <axArupiMDjrp5wmW@stanley.mountain>
References: <20261202-reset-v1-1-7a0cd3726655@linux.ibm.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-reset-v1-1-7a0cd3726655@linux.ibm.com>

On Wed, Dec 02, 2026 at 03:20:02PM +0100, Steffen Eiden wrote:
> This fix is a port from Dan's fix to KVM/arm64. See Link.
> 
> When a vcpu exits to userspace for an MMIO access, the next KVM_RUN
> completes it.  So for a read, the next run increments the PC counter
> and copies data from userspace to the destination vcpu register.
> 
> A reset should cancel the MMIO read/write access.  Otherwise the next
> run will copy memory from userspace to the vcpu and increment the PC
> which skips the first instruction.
> 
> Clear vcpu->mmio_needed in kvm_reset_vcpu()
> 
> Fixes: 0630ce34a00d ("KVM: s390: arm64: Implement vCPU IOCTLs")
> Reported-by: Dan Carpenter <dan@pereq.eu>
> Link: https://lore.kernel.org/all/20261130-double_exception_v3-v3-2-864856664b26@pereq.eu
> Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
> ---
> @Dan: I copied the commit message word by word and the fix on our side
> is very similar to the one on KVM/arm64. I hope this is OK for you.
> 

Always happy to get a Reported-by tag.  :)

regards,
dan carpenter

