Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025742;
	b=NCw8QF0COKjYkNqz5RgIkgdjfsIrZuuuZAjNoN5wJJYbQ7mkMc3lBydo2kGJtoRLYKY6
	 +f2wJc37IlwLfLXM6ed7xFVNR4j6+kq4X2Ug1Gt/Z6PYj3tZ4ANLHozWKLGb5ij572KTD
	 FrPPtXrU3xwFagep3bNWvr/If03BuVlyKl+Uf2A29KunUFSLsqfP3KxnOYy+9mJir1dTj
	 3FcNTZQ2IKG5ilkOZ6X2KnCgs3yST4JSujGnhmGfwSJ0pXP9qSWCfdSAIs+BlvFFIzEzD
	 hNhXx9tVmI6BZrs2udYhymT2MUAa2zorVpNIomufv2Wq2bXYw8tkd1luU5TQc0CFReA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
	b=sUIjSO6l49GlMyCEAC7pyVSJROX6ujuzdUWnwiQTSCOYPKj0Z5pqmFwzCjKJUkL9awbz
	 qeGMRrNtGfBFL2is1Ztx8y5DBKwR9OIp8BHs++fuRXmF/E81T/p34TeV4HPPCH9kR0oDT
	 ivw9UZUrHzgpAbBHOaGOatI6DRis1ntvHGNDVFG22oxZr0nDjAVA+m0q8c5qchBbica/j
	 U2sIJE5xSvF6xkINcV1lP9tV5EvnKo5AL4r5yFR6+nwR9S8OIz381/9b+OeGONk7ZSF3x
	 cUz1cnRiuiJXmsB5qBMx9obFaGCzJ844kTz9iU7DIZ081gwPSQudGw48P/bgzjMmOUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n27qIThE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86847606A6B2
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 08:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86847606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n27qIThE
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso7717e87.0
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 00:02:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796025740; cv=none;
        d=google.com; s=arc-20260327;
        b=m6rqHecjdFcSKJOOV89+4GzMnbrwQVGvkFZ3BB0uMdeMmi7x8KpccprwFQ3GluW/AS
         kRHSISfw4IU+ab3oPxgr20gfHF1Tf6uTqaZDn3we0Wd95h1J6WO4mbarXM3xHMIGdVYt
         dxz6E8pzbH7iqYtVCkDN8RDrrEjBReXJLrzwnApzTz3hZD0qtfbUXG4suetvq9ps35hT
         +UGtmfS04ZdAXkRIhEejwzQ7quUqIpEcPnjxZSN6VuhEOEOF33mXosSG1sHH2RztUWl/
         FrBWh88R3+VsCEFGxReTJzCe0xG6uL6vay9f3TRlGb6sNx39tz4NgA+/Oi9TceyCvOFO
         Yhrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
        fh=ShOtn3DH2JacjDhhRuDN/ZzoL2uaqKg1U53ZjQaTW3g=;
        b=qIJSJLmU/VjTpqyrE8dd20keG0zM/grmWkzQPx6LSZuYMAyAC025WHZ2j0gdvROjdm
         SGiPlA6WEGDnY+PMvgveyR72RP240yLsMgqCU1Zy1v2sXNYj0H5qdMEVWyHMpo7BPKqz
         ggcnj1IBOW1bNDdVeAIUnRS6XXG2OwM0pnH5WLfb/w4HzFqxKvtYqUtzP6/VP+O5baDM
         COHYuGV7+EGx1D59LvEv/Sjufbo+WawnSIRcD4sSCbqdOM3FMsrM+fT7l9K0XKT6h4aZ
         ogYKRJUGzH/zZOsrOROr2C2H9MYaWa+1jSYYs/UQENqoW1YjRk9+ATrky/ENxDXSqbHU
         Jvdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796025740; x=1796630540; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
        b=n27qIThEeG7W1R0qOCjbCe/aBI7yfxGX2iRMlblqeIBejW+uwyyqwV5ENtXpNkpXdb
         DcjjF4RwWmqicKeUxNPfCpxiBI/8YrDdnyBdiZUH2jpwtIxcGhDRNkx0nbCNR4sMXskP
         LQCK1y369BMNvr0EsYHZQGbHXYv/6YHwla81ml/Vh6R8GOqxd0IqoBXjLqOwLfdZsv6l
         jNIyM34bFKBHG+0/F6VM2QBpRnOGo4WCWQmSuRYH11uslgx4iBuWdY1VKQd9uUu/Fz2S
         b5OJCDaSi63aoV+TddRoB68TMlSyBVp4hUQJfGvmjr+8pcUy44xqOwl1QViML7yGAAfX
         WO7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025740; x=1796630540;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
        b=XmV0CTfvuqseFl9kO0JdkCJGtEnxs5C2BtHx62AypLqvbh/4pp8qNwJEn8aJrsQylG
         fbWxlL15NHdDe4wI/LoeZOBw+tAi6VBp7pTuVoMcM1VbiTlNIufiMdmQiahY4G8I6wQA
         1pCGB4JicOuEjDg5PWRTEimE16f1qK8tifvIYot8aB9TGeTCtZfuNcaHLaUdXEWFrjDH
         L7sunicHZJZKt7SQnxFF8Nz8BtK8XkC7xHNGMz2EVq5lh7VNnQSnGCGSHAG3en4cfcrA
         WS/1qHMdDUBInAu68VN0IszWMAycBJLCG/OJPvQTebIUc4dv+uef5nwS62jGoMltBrMU
         T5Bw==
X-Gm-Message-State: APuU4Z8lvFB/C82PfRkZPFmJmB0HI3/AeTsPR8j6d/V160XAXAC5qJ2x
	GgFRiuGr3o+7YFgyPs9peVcEJcKpwaDxSVXXRBEPL8XdUNYupjr3YL/WS4Zb/4kQQ0XnVLTKsOb
	9V72bYMeNq7K4JPS6Dp5mgIn42zGk7U9TK/q44jZ/
X-Gm-Gg: AZFdTZc8zwnpKXZ+tAA2Dbql4VIi2v+hoT/WSc20o7WiWdPWNhJHAiYfDHhYxt4X57U
	bTpVmoXZGskudWu28qrU2xF6gOabnFN+GVC9jqDTpQhmeu2BrIGrhWAbCvz88WGD4/+fVOTPAyr
	l21FpkT17jQ8tRivYtdGIbF8S7+UN0Nxh0ckMiM5q7PTX3LCXZTUdAw2kSzO3rKuBqLjFr3y1+R
	h19JLr3lu11Q5R555ry0SXsjv/9U71fW2BMAsnQeKvgP5X01Aqy6TBrDNf0PtnQaG+LOBDk0f18
	GFrHalSWq7p2r01RkM8dItSUIqZZipJFW42SBwka16Stne2on/YjxVrwM1uC4Ah5GyMuYStdZNd
	gmKAK1L11Y/Drc9dj8Lv/bkzucZSVsWAfa85wCbtlLYVgllhIh2vRnoJS1oIIsfrgc1ri0IDmJ5
	edbH0urdlovd9fG20Qg/tMPMp4N3SiRJ6jSpmmRELscSrxpAY=
X-Received: by 2002:a05:6512:1250:b0:5c1:4cd1:131e with SMTP id
 2adb3069b0e04-5c21a261fbamr990505e87.11.1796025738504; Mon, 30 Nov 2026
 00:02:18 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123104233.95710-1-steven.price@arm.com> <20261123104233.95710-3-steven.price@arm.com>
In-Reply-To: <20261123104233.95710-3-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Mon, 30 Nov 2026 08:01:42 +0000
X-Gm-Features: Aa3M54p6RROCOeZwhFYjmbz84v47I-Ua8_3-ZFyMvRi_divT3TUxV6AhRjLMNsE
Message-ID: <CA+EHjTyUYSbzXu2bZKyWxgkrLwh+Pq+wL0MVgQvoSPcHSTRLFQ@mail.gmail.com>
Subject: Re: [PATCH v4 02/11] KVM: arm64: CCA: Introduce Realms
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

Hi Suzuki,

On Mon, 23 Nov 2026 10:42:22 +0000, Steven Price <steven.price@arm.com> wrote:
[...]
> Introduce the Realm VM flavor and per-VM state tracking. Realm and
> protected pKVM states are mutually exclusive, so share their storage
> in kvm_arch. Adjust the protected VM helpers for the new flavor.

nit: this patch no longer changes the helpers, only their pKVM callers
in arm.c, etc...

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
