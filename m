Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029567;
	b=smnTDX2w62rPCDwEpNx1FMTKnx/XT05j+VXS3gsNTGNjl6pAD+ilCi/l2yMWlvkTddcS
	 qbwEebTSgzX4Glg7RO/ZL3uUKuMZpJBvSMTTfyUonz3z4144FTMU1yD3irdX8emMFkQBe
	 wH1yeFX9AVgUajTRUWOeIiJouvcPdj0sV5jnstH1lv/0JWXLsX0ImYzcu1DrNuNeAkne5
	 gtaUx2DwSh4E5yqtHq+i2tgiRw4hzydPOg8X5aYAO9CiAGgiuU0ZY8ZXTeTP7iE0BM1Eu
	 gVXRJWF18AFnOU7+O/eB+5UPMwHI8wGf/4eqzTGBrLmP4PWoV18JUmvbXW0JJVRXUWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
	b=de1BX2UKCxAeb3r26djKtUYO7mL2wTieMvmgQi1kYKg5i4EwoYciQWxdMm4cZC6/jSA6
	 EojhVpAWMDr61ruIfyiCLBbKFDXLKACPw2OaZ8RcOact0hzJxlfTG+qKpdai/dTKdmi0h
	 ZQ8UhDj/qQZ/Dn66NP2xN+IKk6M3pf1vqHlB2F9eSVBspg6zVFVgNIbRIjI/60uezYDzB
	 egk2b3fm0TWOZGxYJ/h2iUz0v9KrX6k4WgDG+y8axGRe2i+Ztlpopv4E2Hu0zZLhDMkkj
	 ts3T5GOE6Z0FPirBylrIZ4GURnaTJnFnu3CUOfU6dmOOLDBi3gZliA2xLu/4dqIHLzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HP6f3srY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DF8606A325
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 09:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03DF8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HP6f3srY
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c144eb2f43so53876e87.1
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 01:06:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029565; cv=none;
        d=google.com; s=arc-20260327;
        b=MFnvVkoECDxP7Lr8Xku72vpmHxSAoKUELjhJN673qBtVw6xt8GNCGuDzWM8sxCf/pg
         HcdLq9lcG9QHfZY7RGSUjy6JdtXQsQsTywiEIDuT/79jrmXUgIe9lOVJK7fb1ndRhRwE
         UJ56wiZ4d42OYG+Lh4mvCxRtFC4oe/m6vGk9Rn/zXQxcozHxIwUv7T+9zpAAMwUq3iqf
         IkmPor7ZA039+Ll1Uf9btz+Yv3g2Tu66QIxObHirhSWwKpOnFFql8fvIJWGjh25ZFf/S
         2QbvgrDMKLbe+rHk/JukQr5WtGZQk1bMYpjlG7wbKO2aMtXJLPWExebpF/r8jQB8u5WI
         pGMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
        fh=ShOtn3DH2JacjDhhRuDN/ZzoL2uaqKg1U53ZjQaTW3g=;
        b=UCbQNozcCGyO4cwQrSSFKcoIIVkivAhZQ4lcHjZPVlWJdljq/FVxCauKG2eVIi7Xop
         WRru2xGRGd5oK8OQIrZwUetggCF2xdfste7oeI2k0Y8EN9cBUEc+FxYDlBxSeiYX85Lp
         PJ3LuIGkADklEFw+pXYz5Oh7eZKtyHEm9Mz1IsYTOTQVkPzjYTcJ2jIyESkgi8ofjwwX
         KA6HEy2RDLpX68OhWGSS3kugLEgKjTQinY2Ukdw6p/1UrV2dN2WrJGKxCw2AnXUUrv+l
         3C6sTvlXs2IimNoqd6c9G52w+YgxlaFPL+GNYamH+u6u4GVDa8lzEoSGKE/16xCTzgPA
         ObXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796029565; x=1796634365; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
        b=HP6f3srY2I4HBemFxtrV9jOIYjI2AWLas+brLvV+/4sAG4H9DI0BTjYUVSezqHKt6/
         1xONQv50N8/VoB+0CYFAumQT442zbq/3ljUaqKOq4AV8lRwSmgY86owOuYyw1JJ6ARhl
         svHN+TxfSyey26kc6X+Gm0Yiiy09Iod7Lbz18J/40IClxh8RnrtTV+SD2n+wNdhWHDZv
         Sp/B8AdAWVXKJhyvPr7fmkBTfNikTgZ2EKT9AGt3f15JwNiNxohFIvlXHQ+0qN1g7/xR
         Bx+1FSNqrtQ1NWgv1nFXCkteZZ3DMArbAyVeJPVL5iXoEIvK7Q2V2Awkjpfh7rT1eAJV
         wdGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029565; x=1796634365;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
        b=Mwq1w0vE07n031VXfrWYApl/Grg2y9YkwvYHLLIHa7PuoGpNPoccDqgrFrMSEicy2h
         lAcy2H4aA8YjuDN9Hu1EVGra8uzZylCNCZH6EBrtJ3/qPIQ1egAh84fSDwXGVwGuu5jE
         ImfqVacSWbCUKtVfwJ7pL0pi/qQIpQq2v47hBuBoYs+bt0zbkOUSG7fa0nub4/ZgQd75
         o0Y5v5dYRrj3h2X75yNk/wqVvZaBb6HLbksW6eVLMBpn1G8Qrao0ZTJtVlAFWMJYgN/y
         7M+mUWrGusmn16FJ9IYhMTpp/jHMDx0zuVYPUTdEnfWgv85MXiFFKU3b0T0LSNEKZhU8
         4kjA==
X-Gm-Message-State: APuU4Z9EzIfif+FcoyEOmR4HIEMQjz6/njiF4m25aAH/qCSElUAvu0c1
	cFGh2rLOKw64UU0Sy5qLYkGKrPend0MBGfPBPbPQ5sxCV36RwZ9e4/zXZN2MbbCQHc7FVTJsgvf
	QhtZmwj3Nie6JG4v2EyqrFIBamO9/S1nQOyx4baB1
X-Gm-Gg: AZFdTZcylNz8ok9OZ2zGuFVLiBhLWKvHNrXL9MfCLG5aw8JGBv3CDTtNNk9ixyGj1Mt
	E7XFT7f9e7Cz9wG8Anc8A3c+eYe6Eanjm9qxTsWdLnGFMV+72gZzer/xM6iF9zIjCmCPh+6Pvx4
	DcQriRNjg/OZHhWUmwGYB5Wp7EFxcFe2/T2oFU3UFubV4YlATYlhrjTnlijweRFknQoH9ydhgiC
	/DzphFeBdW9z5k6HlF5xmx/LffBrXc3nPkdUMKieaRlrdsdI978RWmJ3f2zvw/9t8h30RdAJsr6
	E/CPnaJizCCHWxOvXqqapaJUaBtkBK/TAASDrzwFm5JE6BAZm+w78gzLbQQMt1mIqZ2QP9H1Cdp
	P3klFf3ioKWuJaK3OqYzhAaJulvUQgj7JOyePHSSb2eVIWZs1bS95tnBamKQX+XXL0AViLSBpRb
	jPJSgrHUUotReRwXFCYjW9jizxAg==
X-Received: by 2002:a05:6512:3ca7:b0:5bf:f060:c0f3 with SMTP id
 2adb3069b0e04-5c21a26fab2mr922211e87.12.1796029564703; Mon, 30 Nov 2026
 01:06:04 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123104233.95710-1-steven.price@arm.com> <20261123104233.95710-9-steven.price@arm.com>
In-Reply-To: <20261123104233.95710-9-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Mon, 30 Nov 2026 09:05:00 +0000
X-Gm-Features: Aa3M54qUB40ZHe_xbI62ZChc_Uagnw9CCD0nyRdW-bTVp1qSTG-2TNI8cKgQNfU
Message-ID: <CA+EHjTz54b-0pNe6qQ_=BCiRLmPEVpcjN4SNSfy3xPK_M6JsMw@mail.gmail.com>
Subject: Re: [PATCH v4 08/11] KVM: Allow architectures to reject memslot
 changes before invalidation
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

On Mon, 23 Nov 2026 10:42:28 +0000, Steven Price <steven.price@arm.com> wrote:
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
>
> The next patch needs to reject changes to a realm guest_memfd memslot
> before invalidation. KVM currently invalidates the slot and calls
[...]
> Move arm64's existing pVM checks into the new hook as part of early
> validation. pVM invalidation uses no_stage2_unmap_range(), so the realm
> case motivates this hook. Keep resource preparation after invalidation,

With the Realm memslot restrictions in patch 9 being dropped in the
next version, is this hook still needed? pVM invalidation doesn't
touch stage-2, so the pVM checks could stay in
kvm_arch_prepare_memory_region().

Cheers,
/fuad
