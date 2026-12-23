Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018791;
	b=Ya5B0e10ljTs39YYCYmck0Ch7OvNeZrs2oFfF4Kc9K/kuqDKL8p+kj6iEHLb8b0FhfkX
	 UU5OWDQhFpAGXiWbF2sLaXWYij6Tx4HBVBJ45eclyUq86Bl11eMZnma2LMdcj5hmqbBPH
	 mUHjuCJRTFKh7BMFDq1e4KWsAYz9gEO1bO3wgDNc43Quec5Mh934b7Nh8KY/Q8mNloG2Q
	 8EF6LiPfwVILlf8Gl8e9BOoA/JG2W6rZta5lrXiAEoffO30UXJhvSXMP+4nOLzWUkbR+5
	 FdYnsdCqH2dTNbTznSxKIjJnCVrzNqzBlbLtoS2IhEVeHbmFOjbSGwfX4d17DaZC5Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4FfDAmVv4r1BLIqOjKfGme2VeZ7jNqmVQdp8nSKUdmE=;
	b=0kxky521HEYgXCo8U8qH2rsfc2VH95Naf+Al7klsmyHvrmylrobBr3ayvQ9O8XtqnoQ9
	 RSIXFtHo9Oz2yvLvPmHUXCmoi30lvVdOcstqoweOgWHJw2y9Lnpv2WnJ9DTYhnFM3P/Rx
	 HpVfS+rCwdmVdaETaL+7KPedbDeu2gODZvuguiC8Ozxo77HI75vZ4BdEBo0BbVc1LEe9r
	 +uA+XM4/ejW7q+wXnqiiwM0Kx9rCbvCtQ2dn2kDi3uytsohjCndWm5ZpT56FFQB37jHLC
	 Vx26k1EBwryD9enhG6ugHVBFwlOIXHEKkrE4aQOb4WhEVjmqF5HNFObwgI9qnASG2FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=b5vaerxj;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57897606A333
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 09:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57897606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=b5vaerxj
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a3a7cb097so3246286eec.0
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 01:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798018789; x=1798623589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4FfDAmVv4r1BLIqOjKfGme2VeZ7jNqmVQdp8nSKUdmE=;
        b=b5vaerxjDuws/LZ30GGXugaxabMgkKc0W3fa2LFx+xtqlOzPJwalV9+3rJyKdxys6I
         XCnNDxHpUTOs6opczNZ1ldlmdIDw/x+6DrdRzsDtY2Tkm6CiM1b5sqLndN302EsEFtLo
         8SxQznlTf7bs/eRK3lQ/SNn2UorN4kyNysL0xIn952FCzqIqLHAspOIfFJvgMo1i25HM
         cJsAjUTKnfKcN/QvCyxEj8+5I78rrLJAr1YmRiLBIVIRPvC4sqc6CbqajVvBD5waQGHB
         Wur88kkg6oK3EYVVCJJlSrsCGubftuJvo+9F2+spoYztGvgXZSrB9svMxs2dypmZrEtf
         Iq/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018789; x=1798623589;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4FfDAmVv4r1BLIqOjKfGme2VeZ7jNqmVQdp8nSKUdmE=;
        b=KYbJVltMP5782gXqqe/eJhC7h3J9Q5G7GtSPSntfWmG4RtSGI3TIolPdrc0S4eaFpZ
         D2LlQG3b24W1VSmwZS4hCOOM+EV4dQUGvFvOx6dpWikth0g274Bf1WT8Bp6NGT2/Suk4
         7+gENcLi2RQMuK99qjFHpZ3epA+pADgmey3OOFNYYgsz321Z7zZafwk8Uapou6x/fvv/
         ou1GDbRkdSTiP0/STGfzHwBTwJyDoO7/1H0DucqLmKtlIhwUsrKlG0Hm+M8UV0+L/8WY
         tkWzY7BpMrtxca8zODk9wfiMwKbvINV2hmGE1u2yJEiFnFR40QH+8BgeQRf7PzIVtXC2
         Vyvg==
X-Forwarded-Encrypted: i=1; AL+hErHBL8y+5LEod7PityeeznxJDkXIbzcgJU+5/Nn3dr9YgyPLe28FvBWeOVEihUqcMMHnKzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvw0OnbEL9l5RHbub/cpkfos5gdIpnKdwkq3Uenc8ARvcHyotj
	/35xQVylQCsZi/6D38uTqYqcFgC8PK/hNhIoz8dEco16mbk85VAEHkG3H61DaOCg6gY=
X-Gm-Gg: AZFdTZff8S7t1QuTqH78oDR1zkoClz1eQD7pdFOoFGQyDbgxjYs7W3cLquVKgWnS6E/
	PVND953Q6JB3B68fp/2GlSncrSgxnsJKhOslv4VALNuv2yR1G2XOU2I/8Vqh7AhAslYBx5G12yR
	XXfxDy4nkhgD86t7WaEHZa9g0PNH4Y9BMduGz7KA5p1mLUl3HBT+Qd+U5+czncqxO4Z9QJiif8P
	M5v07xHiKLRapzm5Ip55c9mmCLyEoRoeQFTy1MWU14uaUkXfOCMSw+Ur/OW67A7Y7o/sR1DH3FN
	rvroXCl5CYA28QM3Y1DXI/n1gCF5lWxvhkHplqi8IZamsFa1Tae05U8gZ29R4gL1QGRi3vYLzPV
	k9wVpWmbHOrom17OXsYINY7ZGUfDsSPUOTCFiBshJ7ddFCVyBtiaumXdl+qxgDWmcMNBQrozfG0
	BhCfdhNaDD+IocAIWeB/geb387w6/u6rT/3Xhqyj2+eYNN+BcArzHVNT/WiQ6EKm+Ccqnuqx2Sc
	XXl8JWmDmq2JV8PIj/TxjD4CD7dN8LmRpb2YrZLK7Y/0ac09/k8HwCLRU/GYEF+8f8caBiAGRt1
	y1jCq6Pg9kKjMoZks6pgGg6/8T5ZNScBuIlbcp5w/FWFUhYRvd9kc6YHWTx8IZyWT/37qu7tWze
	TwA/Z605TFNxqkI5y/MgNuD2zjg==
X-Received: by 2002:a05:7300:7256:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-38b2787c522mr5262789eec.7.1798018789295;
        Wed, 23 Dec 2026 01:39:49 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm43172540eec.26.2026.12.23.01.39.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 01:39:48 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: clement.leger@linux.dev
Cc: linux-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	anup@brainfault.org,
	alex@ghiti.fr,
	atish.patra@linux.dev,
	himanshu.chauhan@oss.qualcomm.com
Subject: Re: [PATCH 7/7] RISCV: KVM: add SBI SSE PMU overflow event support
Date: Wed, 23 Dec 2026 17:39:15 +0800
Message-ID: <20261223093939.46798-2-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261220140727.1258131-8-clement.leger@linux.dev>
References: <20261220140727.1258131-8-clement.leger@linux.dev>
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

Hi Clément,

Did you test this with PMU overflows delivered via SSE on the host
as well, or with the host using the regular PMU interrupt?

When a host PMU SSE interrupts a guest, rvpmu_ovf_handler() updates
the counter and period but skips perf_event_overflow(). That also
skips kvm_riscv_pmu_overflow() for a KVM-owned event, so neither
the guest SSE injection nor the IRQ fallback here gets a chance
to run for that overflow.

How about handling KVM-owned events separately while keeping the
guest sample filter for host perf events? I can help with the host
PMU side and test both delivery modes with you.

Thanks,
Zhanpeng
