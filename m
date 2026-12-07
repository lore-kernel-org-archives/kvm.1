Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681928;
	b=T011gzpLqoVi9X0IltenBk4CTrs5NBeDfFzPWLq6DGrjfgi2IAPgQFQosFSyeplH5QB7
	 qtL2ZB+mhDSSZyITqLKOjcfcZtvarcJhQ1kZG9EIa/s0qOk2B5c9ySprwNiAlNIMGBv9t
	 aALlU9UAnffnKWuzOY+vFjkvKtm11+WtShT9JAgp8veewBCOWIqJtJDdbCqRZp96vheiM
	 lrQbSjqGNprsMPFOq0WVrRAdlPUyaBs2QToc5WqaoJHMI6PKjNW5Bp2ocxfpZAwJCXtJg
	 zBTJHE9ToQA2s+adooayM6NnoFZ2D+rsugiV4p/EfNwd15TJaLi2nBU7G52u3kFLfMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=5v+DMrxjut9A+CxDf0FWvIIRj2jhXt4t2haW7xAqk9g=;
	b=svAjkADBjC/JkVOYL6FB0KJBWkE1GhnwC/EXEkt9QC6qdy49AmBpblQ2gX3LvEDsScS9
	 BzyLdzVGzdaGXKZq3higXyfZNF9q1kRtqP3VDyr89ClZUAlfBFB0nvgY5qEyp9wl0qyFm
	 Hzo4u1jD2NmagcunGtfG6wQYUEjyzautVPz9sTA/nv0mh0nvI8k+0ThGCB5mDtwrgfDTm
	 H6+EPXS3pjPN8JR2xDwGVp1odkEAgWbXMpGD2/vZp9wNUFzBMwQkxjZmyZiWmjql+my9w
	 iBx0q8Ppn/K/OgUuw1gsb5av/dtuGXETE6zN7tI/YMbqI6sIc//wWPSyt80+fwDT4Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XFqUcm4L;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE183606A330
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE183606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XFqUcm4L
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso4006455a91.3
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681927; x=1797286727; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5v+DMrxjut9A+CxDf0FWvIIRj2jhXt4t2haW7xAqk9g=;
        b=XFqUcm4LBLz9A9cIEuMxymNi8wDt3PC3vp2S8qgzPlVAYZKuHuKRQewfHm08dbIzs4
         DTem9nlFI1pWgEbvqiW5OqA7VmCMK2Z8J/wDgcjBUYjO0V2//iyE60VTByLSbstgFoYK
         VW8LTb/vMDzwgseK1ONYCvX3Qj+4D/VNO9ySxk/PzcieQz/xzqqVZx/E4GrOR9bsTHN0
         Ajn0R2OzNhZCPmrmMUljsq0FGuyfDUGugCUb2oTiRysg6DEH7PBT3Hxf8//JX/BfnUl7
         nniNKvtjQErSPyj/SV3FDB7jXI5fOnrq2y3hnjZb00V59MCHkSSAjwMNzXn5FlgNokTY
         cJAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681927; x=1797286727;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5v+DMrxjut9A+CxDf0FWvIIRj2jhXt4t2haW7xAqk9g=;
        b=y8KiRleLNX+v1gsQNbgqh8l7ii7UUfFy1Iv9z3eSTS9TqdDaoh8tNKJSHHzzRzg7M5
         iFS/MKXJLTMHW7DOhD8dGJSgE19iQbbg+50+8ciLLKkitgUYmj1EMkP8PiHKgcCVkoEH
         HZfxyKCSrti0b0SxrCyIHY1skvN9Cs6pc34SEmOxCnE8FDyxYL/XCHZehraWaBlAhQ41
         EBAIU46d5gelYKkxZCvIE75X73bKtgbcA4yF9hFPdim5gcWFmmaV+Xv2Kvmq5Fta7rAN
         ZigUSnnC9CsBHTxGy0EZq94aFqPZUzFlFpUKd45VFfFdr4td1cOyC6huRoD1BolVdWlj
         ZJ/A==
X-Gm-Message-State: AB4q+uHwhu6wDDUWxPdXVuGEByOpq4nf3tYHZS/vGFOriCofNUdXjvq/
	ye+FTT1Evagz5+7eONpD/Vx5QTYRymEijK5XsZJa+DWJtQI2o0YzYn2jZkp80A0G/Grjod6RM+G
	umgSmSw==
X-Received: from pgba18-n1.prod.google.com ([2002:a05:6a02:6452:10b0:ce1:59a0:99af])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3bcb:b0:3b3:ab74:74f7
 with SMTP id 98e67ed59e1d1-3b5e0680035mr10941433a91.39.1796681926789; Mon, 07
 Dec 2026 14:18:46 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:39 -0800
In-Reply-To: <20261120-gmem-selftests-fix-v3-0-d94ffe17ead6@amd.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261120-gmem-selftests-fix-v3-0-d94ffe17ead6@amd.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668140213.60118.17453340561292247208.b4-ty@b4>
Subject: Re: [PATCH RESEND v3 0/4] KVM: guest_memfd: fix NUMA selftests
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	David Hildenbrand <david@kernel.org>, Shuah Khan <shuah@kernel.org>, Jim Mattson <jmattson@google.com>, 
	Peter Shier <pshier@google.com>, Ricardo Koller <ricarkol@google.com>, 
	Ackerley Tng <ackerleytng@google.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Steven Price <steven.price@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Shivank Garg <shivankg@amd.com>
Cc: kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Fri, 20 Nov 2026 11:28:38 +0000, Shivank Garg wrote:
> NUMA selftests in guest_memfd_test assumes that node 0 and 1 exist and
> have memory. However, nodes can be sparse or memoryless which would
> break this selftest.  Select the nodes from MPOL_F_MEMS_ALLOWED instead.
> 
> Based on kvm-x86/next.
> 
> Tested on bare metal and in QEMU. Without this series, the test fails
> with EINVAL when node 0 or node 1 is not an allowed memory node. With it,
> the test passes for any set of allowed NUMA nodes.
> 
> [...]

Applied to kvm-x86 selftests, thanks!

[1/4] KVM: selftests: Prepare guest_memfd_test for arbitrary NUMA nodes
      https://github.com/kvm-x86/linux/commit/c62152a5fd8c
[2/4] KVM: selftests: Use an allowed memory node in test_mbind()
      https://github.com/kvm-x86/linux/commit/1abe8c261b2a
[3/4] KVM: selftests: Use allowed memory nodes in test_numa_allocation()
      https://github.com/kvm-x86/linux/commit/68dde8b33934
[4/4] KVM: selftests: Drop unused sysfs NUMA helpers
      https://github.com/kvm-x86/linux/commit/0812ed85f541

--
https://github.com/kvm-x86/linux/tree/next
