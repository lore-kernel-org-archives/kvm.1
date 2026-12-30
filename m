Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636658;
	b=rMJP2v/ZAz8V+kjEhojIScrF5xfnRyXp/KR05NDJrx52N8cevq3XcSEum0A38ytFihJT
	 b3sqLi8xj7Ph5ob/JIkSSnl/aF0P/2vlV9HvOMSBpPK8sHgAbCaK+/PjToSDiBBBpj1l9
	 UOKqZbHR8OCNjlZWuAI4FQokRNRU1+dFmxZWJwwarOjYKB9zel6iTySWOcrJWb+OQN5Hp
	 KbVLtzeG2Sv1IomaymhQ2C/28VitGqaHqw7npSpxgfYukLthlhFguDl7MuEwWe4SoA3H+
	 bzGb/DpDjM7XsWk6FL7SZ2QZJUQEX7vw4i8nJpANcUNzuESf3V6HI+9IFWogTMKvJkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xwRXN4/KRwX0O7i67+5RZ1fvJ38Xny5Dz1nPfZHHRUM=;
	b=Q1sQBS+hzGW1hANt/HukZ6Yb7xAwE6GP6JgOn2+ZoZ76AE/omDmSypEh11Wo1Nzd3pPA
	 o0bImA3gqD3m/FWrDTZVpti7v1fVqphYOYMC45i/Op0gDWdNCUtD96GAJUsrKdlurBLr3
	 vaNpfB9cDEomr3FaCkbN1oAbr9ufcfVlb/7TwCLpJdmwt76lTrZYBuwYtmCC46UdYMaIo
	 8Bv28umHc2HMGPtlJ0Lq7fhoC0kYC7fboNx91CcJmldCFF0RYLiAsj3t8/TC0RkV2de/L
	 OwMpZruAH9K5SIWwnbI5DJypxOCvgFl2+/+WR6KsTjlOCL9KywmWqLIg1R3SK916AnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IfI2q1UU;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62541606A335
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 13:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62541606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IfI2q1UU
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38aa699ce1cso12045465eec.1
        for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 05:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636657; x=1799241457; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xwRXN4/KRwX0O7i67+5RZ1fvJ38Xny5Dz1nPfZHHRUM=;
        b=IfI2q1UUUcSTHpEuMtrr9mnbAbJfkUA9eORZnF3iShfOTES3ZyHBR+2xeUUiQQp9Jq
         UoJCnMqdHZae7ekya0mvjUFMKgpBmI872SZNeL0mgc0HJgPfuQrIeld1eIotAjy2xmlK
         ELKL6Sr0D83n/vGMG5U9wAHo6BUKCxON0dPQis436utKoTP758VM2EvhabNBlfVMeiyP
         JYMnBiCPckwfMG6Nn3jL0FRDoTmFTSZ9us5yl/HwegrBCjGX5/5fUv2e9TNwzd8qJaJi
         T8fzJhD5Xnuubv2cWT9173UkXpxwpC2Kkwperq2lAscrsl9+sfTKzoyPcjhttF92WC0t
         ZLWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636657; x=1799241457;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xwRXN4/KRwX0O7i67+5RZ1fvJ38Xny5Dz1nPfZHHRUM=;
        b=14UVtXrpNvSMVUm0YYNECynS9NDVJz4wQVBO37+CvdGX4rIswHAuYK12BFpMbrBdTr
         0dHnGsR2zXJpy8jz2iW2SX9y7cdBuDdQhnr3y2RgIWUyHumN4OTP7VDvqhHNnuWwVCfo
         sNYmtTyHI+o6V/txxdaYe5ZWAkNPHbdJDxLO6uGDjEoww1TIIh9ImfXyGEma3HgOmh+e
         5ztfc3rEa5Kb72MfCIomA70kOiFph+RPA075hLK4S6lQ9ZRyS4I7q20jOwAA4FAbFQeT
         A/venhkK9tBxBC67KCyiZwsNFfp/SXroUEOyw699L9lDgs0VMxAMbwQVDVtjeTFwyTDr
         h+bA==
X-Forwarded-Encrypted: i=1; AL+hErGTQrfdtrWFjzLEYrcoelc3Tnh2KBZsi6hLBQ4OJDU60Y4mkTBxS6IciaDJAO6FZr5Yljw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqP944FgrXHUo8lCUiDI6WZK2OEgSpD49HRix2zC7ddLkd1Qkh
	UjTZ3GW+LoKLm2iFxy65YwtlRIlJkx5GbQ3bRlFeGVAGBo8IkHewwdgW
X-Gm-Gg: AZFdTZcYR7gHP0SlsWdl3wpeGKDjVsO404qwoIYjus/iH0QhHQ4h4/PQBvDcibyIrzE
	XzrIf4sfYE5f7J6XYELI0ZmzbR0fNPhdzZVO+rQThJ25NnETOw23noMb1XXl8aIBlm9uZY0nPwc
	7/GlmElHwMjUm9IIPJXMdcmfiwTvZCbXJvrIY6zbk/YP9tMYr7SiHOn+2f0Be+fiid0Tgzy4WRo
	phpT8z4HwW18EZCQUQkBa/22Q2R5jj/74usoS1vKNi5QfoLIQk/qIK6tZf8siVP8FkCt3RtodFZ
	RCyh0WQKAAH7Rurs98Yy+9CJ9XRVgO47nkURF9JGFWroFEDi7SlH2ZpcXllb2jrbb04x/8Q3RHV
	X3GFzRARAQuUCtV1FuMYhdMAcuSLNpDe0OWLJxcuv+TBf7EZ5cAMfzZQQKDRf4SBb9cWJW7sbb+
	+tauNqlbjhW8VhWVuu3SHYKPF6V5WrdrwWmmPKv/cyCG6msLYBI0e2HFEQ5qyl+kTbf1PXzDQGJ
	l9PShm0QL4k1FpcuKTec9G1WzLcbKztbbCVvAfekzWvarQKigJoiki7SUIBpD6JxFk45JDCP1yr
	sgH9EoHWtO+LbqrTzez2Cch2tsrqbBDaAPXiScNM6TzVPmJ9/tWOzLkPv4s7kWTC34JRkeQgcEp
	Stjd0SxGurWM=
X-Received: by 2002:a05:7300:7481:b0:361:167c:2364 with SMTP id 5a478bee46e88-38b2783baeamr48619264eec.8.1798636657225;
        Wed, 30 Dec 2026 05:17:37 -0800 (PST)
Received: from localhost.localdomain ([156.239.40.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm73140693eec.28.2026.12.30.05.17.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 05:17:36 -0800 (PST)
From: Dailin Guo <dailin.guo.dev@gmail.com>
To: Yuma Kurogome <yuma.kurogome@proton.me>
Cc: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] KVM: x86/mmu: Don't eagerly split huge pages that are being invalidated
Date: Wed, 30 Dec 2026 21:17:29 +0800
Message-ID: <20261230131729.47297-1-dailin.guo.dev@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <40x2LAZjIf4hFW2_cA5cB-ZzdnnT6a8Oy6ueB43WQCn97L0HiLdpE30IacCR2fS2W3aBmb0NNOkmBGA5kY-cZBfL4Odq-93-IEoutzZyyfw=@proton.me>
References: <40x2LAZjIf4hFW2_cA5cB-ZzdnnT6a8Oy6ueB43WQCn97L0HiLdpE30IacCR2fS2W3aBmb0NNOkmBGA5kY-cZBfL4Odq-93-IEoutzZyyfw=@proton.me>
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

Hi Yuma,

I tested this patch in a nested Intel VMX L1 guest (on an Intel Core
i7-8550U KVM L0 host) on top of kvm-x86/next (692aec42b449).

Inside L1 (kvm_intel.ept=1 kvm_intel.nested=1 kvm.tdp_mmu=1
kvm.eager_page_split=Y, THP enabled=always, -smp 4 -m 2G), I ran a
nested L2 VMX guest backed by a 96 MiB 2 MiB-aligned THP memslot
mapped in nested EPT as a 32 MiB 2 MiB-huge-page target region plus a
64 MiB 4 KiB-page trailing region.

Pre-flight check (identical on base and patched):
- After L2 populate: pages_2m=16, pages_4k=16419.
- After enabling KVM_MEM_LOG_DIRTY_PAGES: pages_2m=0, pages_4k=24611
  (+8192).
- Tracepoint kvmmmu:kvm_mmu_split_huge_page recorded 17 events (16
  errno 0 splits + 1 -EAGAIN retry).
- Uncontended madvise(MADV_DONTNEED) control left 0 non-zero pages.

Two pinned host threads then raced at a barrier: one calling
madvise(96 MiB, MADV_DONTNEED) and the other enabling
KVM_MEM_LOG_DIRTY_PAGES on the slot.  Immediately after both finished,
L2 read back the invalidated 32 MiB target region looking for stale
per-iteration non-zero sentinels (0xdeadbeef00000000 | (iter + 1)):

- Base (kvm-x86/next 692aec42b449): 15/472 iterations reproduced stale
  4 KiB SPTEs surviving invalidation (11/182 at delay_us=0, 2/153 on
  0..1619 us sweep, 2/132 at delay_us=200).  Every hit leaked all
  8192/8192 4 KiB SPTEs in the 32 MiB region (122880 leaked SPTEs
  total), with L2 reading back the exact pre-MADV_DONTNEED sentinels.

- Patched: 0/441 iterations reproduced stale SPTEs (0/178 at
  delay_us=0, 0/127 on 0..1967 us sweep, 0/131 at delay_us=200, and
  0/5 trace run), 0 leaked SPTEs.

On the patched kernel, upstream KVM selftests
x86/nested_dirty_log_test, x86/dirty_log_page_splitting_test -b 64M,
dirty_log_test, and mmu_stress_test -c 2 -m 1 -s 1 all passed.  dmesg
was clean across all base and patched runs.

Tool note: the nested-VMX C reproducer used above was written with AI
assistance; all kernel builds and nested-VMX hardware runs were
executed directly on the system above.

Tested-by: Dailin Guo <dailin.guo.dev@gmail.com>

Thanks,
Dailin
