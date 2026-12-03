Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325805;
	b=DsJyCSEgjq+dj2w2IKZTNEqTn7xjIHqBlqkgCrYDA5qq+SOcVkoUzzc0Gu1On1k7Ibr7
	 O4aM08TiGN4eMNES4KSLMkytZJgOPIRoZ7G9H7q+rVyVCnISf1jo8fa4O8C1a/2dhiu94
	 GOUmU9lXRDjbQjx8uhM0W8+ZtigSQyyaineDnKa4+OUCQa67keHf7kurz3bRcTpeLyrds
	 RoGEZ29T/Ybs1E8HBzgfXUIuBGXlnrg6VLXR6mx7gSoMArJp85YaONEieJlONeKUgWj0R
	 naQ8d9aYETdux9CwM33D8hngOedcbmvpdZrZdpyT1BKSPIS1UufQ/L4mLadwyyC23Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=;
	b=IqCTH5WwscX3XiNcZAqPjQtC1y2kJVkkrStj/IT9hYBk2UmvogFeULYtuSk5ZriGY3cq
	 ohIXRI45dduyKr17lgUqJvlrWDK2rHotQKEQrhYjYSjmafd9M4/7WnxYscvCXAYNUnlr1
	 JEoQ78SZ9H7TXTJsi7NopAh03r+US9VpbYQSnjgqPm74NW+Te/AzCreJ/C5UpcpRzMb+U
	 pmsmSBpsP3VxjnVqaQ3d/4KrWSUwTkSddI/J2736Gawh48/5ofyM5Ygb43SJWat9Gp9sr
	 wUox6VCxGD8Crnn4Hu6qxbjX2CFQj95XaB7OmgX6eu1boW9pagr+5RZIey9PBxVwa9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pp3Epf4Q;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCBA606A697
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 19:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABCBA606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pp3Epf4Q
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8628955a085so245147a34.3
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 11:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796325804; x=1796930604; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=;
        b=Pp3Epf4QrvzgeHeoYYuZXhjPlI7JFtM5YNszmQLuilNS/DG3dW1QGRRnClklvC8gsW
         0ljcAlO4PxDhpQvwxEXQxEMDAYZNSnlB7yj0ap5bHjjzQDVTXHzRzlmwea66/6wbtv+x
         6PVnxHKOguHnTLhb7j20WybvjwTGDIw0HDL15r0kzgdH7OPMbMtzR4+JVNDqmXd3mQbz
         PeixTxQAzrlpXDc8BHdZwG08j8qwvU3A054bPGS0AI7rjWIJfoXo6YmfRK/8lxFvlq8Z
         ajMnPKLAtIPmHBsWtz65y2D2iY+TkJo99dq9+og/S1SnrmyNcHrRGWTKHNujjJqa4wdr
         OMFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325804; x=1796930604;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=;
        b=Gr393CYtIuSHSrcVohtJ8D285rx+47kkgSM6HNB+4E3LaBSTJFbMsE0V7ezzlkr0rv
         1aMhPS/8b9urSOE4gKqSG472Vb3V8Hx19c3f3EDmGJek5q8Up5E1WADuoqDq28MrxeSt
         OJDVkEKVvLfgLr/fwE2J8xPvuCto5tGjht/huBUt0zzTz+wl7oZqo/0ljroy4ggiJ1MT
         2uFMsMzpmSA2t+JUf+FYXxs1mJXJ2yu4HJ5SIXPu5Ajno2TOMQfNlAzEGIaEzb/b529T
         Z3IuoIXnOU24ighMEcfY5UGcWGI8M1QK+F98Rx82v1SB7+sjUdYL48KAyF0FA6i8rf3P
         cUzA==
X-Forwarded-Encrypted: i=1; AL+hErEwlJezQGnI2j/Zt7zAbB5G++L0b4G1HQQ1Bx7d/cUmp6bvh9mDVYsPXhrpXbByF+MY6Ck=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TIOd/GxdfvysuYP+i+6K5lAv4kjzqemV12lhdZA66A06Uscf4
	hJLG9T271Ee8J8jvZtnAfzmiw0I/gO96n0Mgyss2MijUiG3jiowOgsVABZHznrCoAGh0Agwu0ge
	j0bE7kspiqXWR1dTPE+l7/9cHMg==
X-Received: from japw3.prod.google.com ([2002:a05:6638:303:b0:619:df4c:2d74])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a75c:20b0:71a:f235:d69d with SMTP id 006d021491bc7-71b3957d96fmr25961649eaf.71.1796325803463;
 Thu, 03 Dec 2026 11:23:23 -0800 (PST)
Date: Thu,  3 Dec 2026 19:23:22 +0000
In-Reply-To: <aw-aXyxQlurQrbuM@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-19-coltonlewis@google.com> <aw-aXyxQlurQrbuM@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203192322.2294915-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 18/33] KVM: arm64: Enforce PMU event filter at vcpu_load()
From: Colton Lewis <coltonlewis@google.com>
To: Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Oliver Upton <oupton@kernel.org> writes:

> On Thu, Nov 19, 2026 at 06:52:00PM +0000, Colton Lewis wrote:
>> +	guest_counters = kvm_vcpu_pmu_guest_counter_mask(vcpu);
>> +	if (!test_bit(idx, (unsigned long *)&guest_counters))
>> +		return;
>
> That's a KVM bug.

Ack, I'll turn this into a KVM_BUG_ON() in v11.

>> +	guest_include_el2 = (val & ARMV8_PMU_INCLUDE_EL2);
>
> We have the "kvm_pmc_counts_at_elX()" helpers, those seem like they'd be
> useful here.

Agreed. I'll switch to those.

>> +	if (unlikely(is_hyp_ctxt(vcpu))) {
>
> We can do without the unlikely() here.

Ack, will drop.
