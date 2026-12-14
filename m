Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244007;
	b=Is2LMzpVHCqkRciBfxAPnBu3scXG6wqbelfixmAkObefs598qcHiGQStqa3cm5Loucmj
	 pd5nSJVHIT2YpiCueMi6WZw2j94WYR9DlpGyDeFlveAj4fGJjYnj3OH8KUlZrN0TQyPez
	 4EfQDslQwJHBNnfnUHvMApZ9LLkVbnAdsHz24oKpqBk/WudquKJ/LoWZi/u0d5nms3JpV
	 AZbROLy9IptP6LBQ64KIE3hDVcNH0ODxc5p4WMvqElbkEpzvvr+lYRnMTbMiJKeOBVa35
	 pqwJ9azGrtFw3Jcq3qXjO41azSUfb7e/sEItU01k1Y1UPfczk9eofWqPlWOsJXLzZVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244007;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=kNfvYxlvX0GAzNHIxx3og5vnM7kamIzf7EKEBXCCmNY=;
	b=Gs7Z/vzaxPE2AxXNSvYRy2ruar0Exg+ztxuEruYRdiJvlUceoYMhpLyvXcSNABBHYiS2
	 +OmxVliXemsbf6ziPrnG7AP4ZKeIHvwJFNf9QB596bzcjDzTMuLUojbA0PbDV82k11vq5
	 wdjG/cvLfYZXuB6VCV3OP1P7YJi2Rtdh/3QNm676+7TVpSICLjTeSGXPqTZiqGBg9xLkT
	 SPt//BpITAXKrAk+m3Dh/6mHGqR7fe+YNIIijICp8wkVpXpl5hocJoiOd+3ZV7vWpMtdC
	 Qjsvxy6+Vtmh7ZNnFBtcQ9ACb9c8ngy7J/62xHtemdCRycsMCHvPm2DzBnb8n99LUCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="E/89QDic";
	arc=none smtp.remote-ip=91.218.175.195
Received: from mta0.migadu.com (out-195.mta0.migadu.com [91.218.175.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6FF606A339
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 10:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A6FF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E/89QDic
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/xkTYsbPA3O/7YH58l+Em6aPPSCid+9EQmp3AaBeCGI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244004; v=1; x=1797848804;
 b=E/89QDic9S/gqa2ANR6/dO4aR0a55ISJe1mBacbNrHr31WJLOyjG9gwoQ34JedRt68p6BA4e
 uki8oC0R0v/RidCp/B6XFwm8uZK3ap8W2PxaDzuFhEWP7eOwMQEYLjrmLCii6G9szhPJTTH5IPf
 XuCUu2JmPNcSbLsVahMCtzUg=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1138552e425c2675;
	Mon, 14 Dec 2026 10:26:44 +0000
X-Mizu-Trace-ID: 1138552e425c2675
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c35549daeaso10242e87.0
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 02:26:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGYp9iP7lTkRoxoyKiuUWQ5yX51Ub06gGIgxO25xU8BcCMAY0GTVDq0U86JVHvkAR80eF8=@vger.kernel.org
X-Gm-Message-State: AB4q+uENQIrlJHJL7lOn/o6r6TzCldoIzJT6UTaqkQXd2lM+BFzjVIOM
	pi86XkcyXOcJvkEX+dYPAZOpZxmtyEzEYaUWzSj9n3G+Q5+0J/cm6GkONaAC2bboy7ya6fvZAyS
	LIKuvF4NG2TfyqnSTNnqT6L1+0vzr3eetGPAaWeg6
X-Received: by 2002:a05:6512:2245:b0:5c5:f3b:a883 with SMTP id
 2adb3069b0e04-5c511bd15c2mr128766e87.7.1797244003314; Mon, 14 Dec 2026
 02:26:43 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214093625.3652669-1-fuad.tabba@linux.dev>
 <20261214093625.3652669-17-fuad.tabba@linux.dev> <sashiko-outbox-268246@kernel.org>
In-Reply-To: <sashiko-outbox-268246@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 14 Dec 2026 10:26:07 +0000
X-Gmail-Original-Message-ID: <CA+EHjTy3csOr5wEpGXP8bYjkPYX1w2-EqwsnZwytmj5afkMscQ@mail.gmail.com>
X-Gm-Features: Aa3M54qQ20TVRCa17cPlP6Gi_HXqWKWd9_BErkeaQ2mjjdVWXnBf6GA8cCDR8T0
Message-ID: <CA+EHjTy3csOr5wEpGXP8bYjkPYX1w2-EqwsnZwytmj5afkMscQ@mail.gmail.com>
Subject: Re: [PATCH v4 16/18] KVM: arm64: selftests: Add pkvm_exceptions debug
 and SError test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:57, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: selftests: off-by-one step guard in ss_handler()
[...]
> [Severity: Low]
> Is the ss_idx <= NR_STEPS check in ss_handler() off by one?
>
> The three stepped instructions populate ss_addr[0..2], leaving ss_idx at
> NR_STEPS (3).  Allowing ss_idx <= NR_STEPS lets a spurious fourth step past
> msr daifset, #8 write to ss_addr[3] without failing, and guest_single_step()
> never checks ss_idx == NR_STEPS, so that extra step goes undetected.

No, QEMU takes a fourth step exception after msr daifset, #8.
debug-exceptions.c has the same check.

Cheers,
/fuad
