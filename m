Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536801;
	b=lMSNO0pOT6fsAxYM9E5Vxrb/xOcTHB+Br5OiF6nGnmJXbqN/2mpe4WIL3dlhjWZQVxVf
	 fe8yYmMX5Hm1gZomAOCaZvO9kaLbeg+DMMMUxasRL9VPqT0dilpiMvlKV5xlgArIFjlbV
	 XTaKtVvhKcgGlozLbOGBObrBHJzfTaR9tk5ZnbMJb6Z1MPZjJ9K36Lds4i0J8N5bcNClM
	 R96oAdYQEJmV702qPfwx1GfloZHyKuS68oQ8JwaWWASl4UVn6sFhjWnhLPUR0/XsLtwrQ
	 1ZKLqM/zigi/BF/bOxGMI3jr5qbS9uxPWQZlxOv4zTOi7opPzfkR+gi/CnRek/ptKBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=kw0WlrD2Ns3rhK3017m2AiibAMnvMN0rIq0Z/OOYKKU=;
	b=bB6fkjzv5rvdAib0XddFCqn9k442cjuxD7BGfZSszUdOtwnftjDvDfS1baGH1pHSf6gh
	 yy1U6rCytWFclWE+7wgeOSK00FZ7nu16k63q/M29fP5F1QZUuYMz3nNULI9KHGUvtNXwh
	 YBZiebX15/VwZwpptJQyu/3vuCIsDc+J9fLliwF/uinFGmj8UHuIZ//Td7zf4Ww3qe3YS
	 MDomiCYvChbf20QzVSepxz6DXFihE06bc18hCiptDn3FxnTCHO9ksX0HppBVDVcSJ4ZrQ
	 ppRu5/+6RhGsoPT9ZAGKe+PtcG9rqSMXurqnowGBI7g4y6b3Vu54Ib08Ueb30Zd4xbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=czY6X4+7;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72255606A331
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 19:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72255606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=czY6X4+7
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f01f296937so10246115ad.3
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 11:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797536801; x=1798141601; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kw0WlrD2Ns3rhK3017m2AiibAMnvMN0rIq0Z/OOYKKU=;
        b=czY6X4+7iBvDi8q4re3Ehp4+LFMQpVhQj7RyMEODy3PxWT48bodDF3cALYPwEoslX/
         jmIEuP7/bbvaZdOBJY+mMolX/mSRpT0k5zbHpVBOyW0djdOrXV9KLQ0+0wcnApdf5ZOx
         PoP5FD9jztyHKRo5jSaIr0d2TtcYA6QiKsGNJbc1Mons2AjlFaKemdZ6W8Q/SW/obXZh
         aI0C9dfQc6CpM1EsQ7c8bfn3ES+dMFFjFYZED8N/0+vzIcUKNr6yXE6RITW6urTTghUV
         HBa71QeuBk1TaMuElzMgzmPvdv2UtZFx3h8YvT7d3u6i3yT8XxHL/DoUTAhj0eJwIVAP
         R2oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536801; x=1798141601;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kw0WlrD2Ns3rhK3017m2AiibAMnvMN0rIq0Z/OOYKKU=;
        b=iGiLqtoFFVSKHpk9Tjf05lHhQ9gpf1VafzVE+vsMuCcOk+pWZX9CwGLX6pTExg/Rks
         UDLzYmC9puhqbnYV0zlfb21yTU647rU/Ic171gtaHzeESyiYtVdoh0c8dAGIgVhtwJL5
         DqsDZgFI0NCxOKaAOQPLbjDAJvpzez8RP0mRBTXxAJ9nMgof/vI93f+hIFtPLuWbTE6t
         w26Gm362nT33J+CEdZfElnmBwAxiGkeXWPgQa6Sqv5uu7HrJhf8Vm8IeiEPDiPpsXoYU
         jJCQVQlIvjjOLqfcfzbCXWPQRvhrWiVjDQkZKYGFkWW2tAtuf9od4nisLJBBPNTzstU0
         eDBw==
X-Forwarded-Encrypted: i=1; AL+hErHmf/YqHDwOhQ4gN0y8uxUuZqSoHI7147v3QRrw203NMM0aRCoLiGBdN1SBSEc6DnGahZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTGwwpz8XkEzmo/eoiKMCiMADPRjA8Y6HlCzwjzhqc2OWvD3RW
	0VJPvb3TfumWApstbrazTh+HCiZ3vqmupSIXifN3ymZS7bWGBwV9GoHt3xLGacLIJA==
X-Gm-Gg: AZFdTZdGN1UjpG5bpd76vFPAvfuofCogBsTCVvVAzxc+Vj7WhAv4OXTbEVRpnNKneaV
	gnNqP3TiRPMSbVgPNwUn0ty8KEWLJpg86dT8zUqFuvH9/xZiqA+wt3QsJO1RqJR1oe4Ssk+sdKw
	2+u0LJzTMfelAKRcww4t1c28J8KN4qdduSgUtunvjsBdl0hu67PGhBv42ScegpOv90mn4hIBFYu
	Jpi8MbpweV8fB5Ft4uR3zrdJxvkOG21Cs2Egohb4+w/gU7BOkLzhTb+gi/I+aZJAvGy2lA2467J
	aMsOzw/g4SOSL3Kj74r047BgUCVpMN2dahLkxZmBcv+Sliy31KGQdswVhZh5PXCvNfGfPIszhEg
	GjHHpNkvi5Db+JgzGXbl8pIcH+PAPeT7RJ937zcRBmPmSXEP/RGh51GnbTSEfLdmoEOPlFd9qP2
	h5jEC+fapYCLBCpsSxgyTpkXTetnOyztSCEiTV0zQh4a9ff0RCcbEnBmdubXPmJbl2W/809Y3Pw
	LFa8Bc3UYsTTCB45SlM91wwPmGPxr8VdV1y2TEhs280UH4HwsJkEbGQa/+y0d6E5iTyZ53cH1s+
	RGFpGoGH0f9lMjPT+k67xXAvVL+GoCzcAkHmbEKsX17Ym4UmqOSE6RyYlHb5yPGeg+WtxofXvat
	AozkJ4N2tdg==
X-Received: by 2002:a17:902:cec3:b0:2f5:3767:629d with SMTP id d9443c01a7336-2f5488db7eamr26995585ad.5.1797536800232;
        Thu, 17 Dec 2026 11:46:40 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9d8a8sm80253105ad.51.2026.12.17.11.46.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:46:39 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 11:46:38 -0800
Message-Id: <DNN9M5H2HD8M.1YV1OFS16DH31@google.com>
Cc: "David Matlack" <dmatlack@google.com>, "Shuah Khan" <shuah@kernel.org>,
 "James Houghton" <jthoughton@google.com>, "Jason Gunthorpe" <jgg@ziepe.ca>,
 "Raghavendra Rao Ananta" <rananta@google.com>, "Simon Song"
 <xinmengs@nvidia.com>, "Matt Evans" <matt@ozlabs.org>
Subject: Re: [PATCH v4 2/3] vfio: selftests: Add vfio_pci_find_mem_bar()
 helper
From: "David Matlack" <dmatlack@google.com>
To: "Mina Almasry" <almasrymina@google.com>, "Alex Williamson"
 <alex@shazbot.org>, "Peter Xu" <peterx@redhat.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, <kvm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-3-almasrymina@google.com>
In-Reply-To: <20261211190049.1029532-3-almasrymina@google.com>

On Fri Dec 11, 2026 at 11:00 AM PST, Mina Almasry wrote:
> Add vfio_pci_find_mem_bar() to libvfio to locate a BAR (or range within
> a BAR) of at least min_size bytes that behaves like ordinary memory and
> can be safely read and written without device-specific side effects.

> +static bool vfio_pci_mem_bar_verify(struct vfio_pci_device *device,
> +				    void *vaddr, u64 size)

Since this returns a bool, name it vfio_pci_bar_is_ram() so the name
reads as a condition.

> +bool vfio_pci_find_mem_bar(struct vfio_pci_device *device, u64 min_size,
> +			   struct vfio_pci_mem_bar *mem_bar);

Let's rename "mem_bar" to "ram_bar" throughout.

In PCI, a "Memory BAR" is any BAR that maps memory space (as opposed to
I/O space), which is nearly every BAR, including ones full of device
registers. What this helper is actually looking for is a BAR backed by
RAM that can be read and written like ordinary memory, so "mem_bar"
reads like it would match much more than it does.

(I'm the one who originally suggested the name, sorry about that!)

> +	orig =3D READ_ONCE(*ptr);
> +	for (i =3D 0; i < ARRAY_SIZE(patterns); i++) {
> +		WRITE_ONCE(*ptr, patterns[i]);
> +		if (READ_ONCE(*ptr) !=3D patterns[i]) {

Use readl() / writel() to access the BAR instead of READ_ONCE() /
WRITE_ONCE(), like the selftest drivers do for MMIO. Same for the BAR
accesses in the next patch.

> + * Return: true if a verified memory-backed BAR range was found, false
> + * otherwise.
> + */
> +bool vfio_pci_find_mem_bar(struct vfio_pci_device *device, u64 min_size,
> +			   struct vfio_pci_mem_bar *mem_bar)

Return 0 on success and a negative errno on failure (e.g. -ENOENT if no
matching BAR is found) instead of a bool. Use bool for functions that
check a condition, and int for functions that do something and can fail.
