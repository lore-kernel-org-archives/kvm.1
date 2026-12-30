Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596598;
	b=dLQelq5qDnarNsADs5J6gwJvlkRzEgPCFJTK4ewOercT4Haef3/U4Cs/T0zTA5Ng7Kcj
	 HwIcrqKwizzlL34Gieq8hVZjJOxVx4AOsCc3/Q1N9UjNOpGqB9ZfgUQ30p8jpAj5VeHMq
	 VKmTMbN2UMZKPpb2Dc5C2OfR7H2tkPnJ038RKGAxC+ToGiC5VoD6/vTlZlPVUp9ypxqcE
	 XrX4TwQatf85mI1PSc2i4/57dabXUrA7R2v/ZOaEP7UO4lFQkfs3F5E7K+YAfsoOCgpij
	 PxTOzHfrjzwsoOjCrXrPSgCsnJtBZQ/d7PPeLsMDQWHjOYie85vB6aTzs9skxkxomdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=cUULrU8FvQq+NA+f9SJIcd/66K5719k5704g94vrRkU=;
	b=3GE2Y859RVbA4dqNtcTafYxgA03BW78L67XOzyMwurpQVoo8hC2ugCvBFG31aq8TocXV
	 CZ3k0Vvg+qpZEuWBYyc58/x8C3A+X2pAInLF8QpLwLl6FvAXOisIVWqqoKJ680xZbOpwO
	 ZjUbVmB6JRBqGSUxALSJMBuHl0yrtF6C3BEf0k0vk3jgPSvgpyqKIUwtCgXLES0vDOGTU
	 KO229dxx9MD3oQUGIuHR5y1wfpDVeF3cxJuWQPpd6IfGXy5e62sHVthaANOGIO8wcIcSq
	 aFQH6Q94eIV7PY0em16lTthN4xYar2DvjH7Ir1kKTKz1hRpc3+3f0QhYqapW9DM8eFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqvSlPqj;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00893606A31F
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 02:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00893606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqvSlPqj
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so2590529b3a.0
        for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 18:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798596597; x=1799201397; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cUULrU8FvQq+NA+f9SJIcd/66K5719k5704g94vrRkU=;
        b=gqvSlPqjHIFpVJ0kR5YYFLBEY2TScWm6vtMq14EsuuBeac/gA6yhZscySe5ILabYtv
         AsrDynRg61v1sXVSXxHBoEM+VDPG6LhOqrjkSkO/tB2urWCLZLF93aCPQneRuxlLWbry
         ZSIM6LarRutpRQCDHslWCuf5x3nWuI2P4x76par7w+PPj9Qk+fDO2t1ANXPbYNL1cJSg
         JUaOw01b79gNoATK0rzSa7qyCHbDe55BWlmdfGD/vZ58+HVNjhctue5fcYFcNf8tpg6Y
         RI8Gq/k6ulIXCItjTY1F4BZEs8j4BvOZVNESOON/6UWRQtRc2vLLipLDzRbHy5qoue1H
         lSAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798596597; x=1799201397;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cUULrU8FvQq+NA+f9SJIcd/66K5719k5704g94vrRkU=;
        b=g7jitOAC+IRQN4MbJqB38vFSNn8pD7fV1lSXiMVxZDqXSTfAgfs8Oo7+oce6vnfPuw
         oMSsNbV8cHEf23GVFF7FM4Wmcn+Pq5R5Y5U2aFGo5eJ9cEfCSr5U05LWJI8WGyaY2/w6
         NjkFwppfP7bE3h312GaTE/IgnuAmLiXmgqz0u6Pw93eaj41I2SmKA6FNx3qvFYWl9Kb5
         Qcib/jjx4F7wXXK7TbQmRU8LASyZgKY0/fg56pTawFRhHvElrgJB/OUMsLUCBZ3hpmGn
         3fnYwd56hIzyUnL5CdQj5RgpKRrkdMJaJzSzUa8jIvegdk5Bz+oBQXhMF1z3XXoDUbuC
         K9nw==
X-Forwarded-Encrypted: i=1; AL+hErE0Rk0l2Xon9gNla6J9LRjCBTyvKusIDsksMDRBsP6pKdW3QpoJ4xnC+n5O7IcfSq6rdh8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCKmrV6IVqzbQ+/W/+ww1/rkex2Dr7SRxB9OrrJt3z301hvW7C
	Q2kAZxC781TM9PVHP6Et78KUPLdVJhxSOksayxxxgmucTOha56ER0JjP
X-Gm-Gg: AZFdTZeLSg7ElaKLuUhq96e4Jkx12Tv7G68evb7NGPQaCvCm3knj7Si9CLM/noVopwc
	wLUhlJk1hjUMZP7IkZ/XYaZ8N+ph1WHum+cQ5lDSYNAIcm9Vw+W5Hskc0qZ4RoeqhJuwM9GC5Xb
	80X9yygm33bJMYI/X0hyX9s1m2/ZD149J85cmpjt6J3jSiL0MZQtSmFnWdigDALbLGa+rO8aX0x
	KEhloPD6pdKzkv6PfNRXFlzk4Rm0Cp1QaZHReq7gTVZvm5k2oY0XwNzWXjW0RrC0ShN9lYpJtNS
	KPXdKGxTtnXqDJywIy6IjpnYP9nRu9Cl/2kgmJC8L7XHXakTbHzJRdjJACnOSRC/T8G/IlwyOwf
	xG6XfJbtTgbs7VcZiIbAUV5IOALl5W9jwkyw/44r9F31E7HgXhkn5pA0LSAjvSjuZ/wvL/Rsu/Z
	FadUpxU+Sz/v8M6C1noie1mf8GOSo6TZYuLx/+E0vVNwrDcB17otfqcmLVnJK/o4jN3UoOViFxC
	hy1amfkDAnM4/IpfQFNfsokOY2zKSWMxdqOo6zks08LR/QfVVGuW80+LeBHzBvG95l+nr8QDsn1
	0cFi6lhsojr70GTIn5FViW6YhG3pgAnoNYDQ6ofYjasbIyoMTCB6OswEDiPJ2csaIEs=
X-Received: by 2002:a05:6a00:288c:b0:8e3:5b2:6d6c with SMTP id d2e1a72fcca58-8f274db0694mr20518122b3a.19.1798596597258;
        Tue, 29 Dec 2026 18:09:57 -0800 (PST)
Received: from [192.168.1.100] ([175.152.159.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm23642275b3a.9.2026.12.29.18.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:09:56 -0800 (PST)
From: koazy <koazy271@gmail.com>
To: qemu-stable@nongnu.org
Cc: qemu-devel@nongnu.org, mjt@tls.msk.ru, pbonzini@redhat.com, mtosatti@redhat.com, zhao1.liu@intel.com, kvm@vger.kernel.org
Subject: Re: [PATCH v5 00/22] i386: Support CET for KVM
In-Reply-To: <179828668774.6316.12692044473271203848@gmail.com>
References: <20251211060801.3600039-1-zhao1.liu@intel.com> <179828668774.6316.12692044473271203848@gmail.com>
Date: Wed, 30 Dec 2026 10:09:50 +0800
Message-ID: <179859659084.3544.1380657134006572132@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi all,

Following up on my December 26 message, I have prepared a smaller
alternative to the full CET backport. Would stable-10.0 consider
masking SHSTK and IBT on x86 KVM, given that this branch lacks
support for saving and restoring the corresponding CET state?

In the field, PID 1 (systemd) in an Ubuntu guest took SIGSEGV in
libc. The guest kernel logged page-fault error codes 0x44 and 0x46.
In a separate reproducer using a custom init on stock v10.0.16,
PID 1 faulted with error 0x44 in all five runs with SHSTK active.
All five runs passed with the full CET backport.

With -cpu host,migratable=off, stock v10.0.16 exposed SHSTK
(CPUID.7.0:ECX[7]), IBT (CPUID.7.0:EDX[20]) and XSAVES, but did
not enumerate CET_USER. CPUID.0xD.1:ECX[11] was clear and
CPUID.0xD.11:EAX was zero.

The proposed change against v10.0.17 masks both bits in
kvm_arch_get_supported_cpuid() for CPUID leaf 7, subleaf 0. It adds
10 lines across target/i386/cpu.h and target/i386/kvm/kvm.c, with
no changes to VMState.

The patched v10.0.17 builds with KVM enabled. All 42 existing cases
in test-x86-cpuid-compat passed. An offline comparison using 5,276
CPUID input vectors found no differences beyond the two intended
bits. I have not yet run a guest or tested live migration with this
variant. I used AI assistance for the code and testing.

The trade-off is that guests previously offered these features
would lose access to them. This changes the guest-visible CPU model
even though the migration format is unchanged. The full backport
preserves CET, but migration to unpatched v10.0.16 failed with CET
state active.

1. Would you consider masking both features, or only SHSTK? The
   reproducer exercises SHSTK, but IBT also uses CET control MSRs.
2. What migration compatibility cases should I test before submitting
   a patch? Would you prefer this change in kvm_arch_get_supported_cpuid()
   or in CPU model feature filtering?

I am happy to run further tests. No patches are attached.

Thanks and regards,
koazy
koazy271@gmail.com
