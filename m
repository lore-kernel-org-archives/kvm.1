Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899011;
	b=gGOvuBS1wPJxr0q9H9firdQPSCtjcMDApNkpXoVFP8xsXREFx+Ze+1eazsuVf4+vJCYQ
	 kA6lXWHQyip6fNFfJYp46UpAEWijTH6ZeoG/xaHiDXHZiQW8F84xvnY30cOgH68e9iIex
	 0lnX+VD0TsGK1il9p6N5pbPT8GtS549NssowL/466kf4HLMiAqq9BiqFxQLiy62pnujYF
	 EjKSIvBYFdjtW6ZKhLAjRqEIhTNLRBT40Sx/E87uCB+OpjsQ3NV4q4J02u556U3BQ3eCD
	 zTqnrNZLG9GSy2ABIsL5a4ruxgBI0W+In48uOeK2k+1gUjY7BxohJf004tKC1cxTd7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899011;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=CKQoq70SzTX8ZO6TvIcr6Dvae3CJR1zllp1FoHpE+9g=;
	b=BOsQeqlfdwMjedM481u1dqBUbhJXDqkfA07K8jDgtpp2P8FBCDouJh0gMkHhHY/GwFPy
	 joZJPIksiW1whC7HKS7byHFCgd86Fx1vQkms8C7jNa0jqDQXAncPylI3VR3VWlJLDEs8x
	 ogzq4EwmPAdqd1sPl+81AyVXwHPyABZpmf6o/DC79O1qmoHordDKdCairW+y5Q176c2wW
	 P2quztYZG5TjiPSU7KGS6/eAcp1aKX+wL89416WIz6izvStBoMfMxE+o2Gy8I3uW4+IoA
	 2sO3ckgmoOjscrxTQE413pR6sf/2vkU5icq2wgy2+ZD2cp2MX+0CBEH0quCXtoZJNwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GW+E8IXf;
	arc=none smtp.remote-ip=95.215.58.135
Received: from mta1.migadu.com (out-135.mta1.migadu.com [95.215.58.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00EA6606A696
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 10:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00EA6606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GW+E8IXf
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CKQoq70SzTX8ZO6TvIcr6Dvae3CJR1zllp1FoHpE+9g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796899009; v=1; x=1797503809;
 b=GW+E8IXfM+Gw1Zf1WYiQc2tE1zWJndSV67t3dijcCKttusxRrWM4gzumjdnoAzTMYHpQDrQ+
 D1OXDHUyUM07w3DRF0e0T8r4NjzkvaEs62Cq8LjiPZTTFPLAf6aReu4w3wxRpEitKihGCr1AHAP
 msvtrEwZbRzX5H4BKc/dq4PE=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c15fb2e32cd95af1;
	Thu, 10 Dec 2026 10:36:48 +0000
X-Mizu-Trace-ID: c15fb2e32cd95af1
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c390766295so3815e87.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 02:36:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHr77MNKfVHJqP8hA/ZVz0/DFgbCVn/1VjyyVpoOJqAVI7Agfdv2epLZ3FRew/hldprX6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uF705D15NphEwD4nY8qW9GqVAF9OHNz3AIuGHr5KQuDtpGhH3sY
	gPZx1IL1oKXOvGfNioufa2rpJ6T5nSPiUN+8rTLVKYqqokiFC1NiWAnGhwBH0rk/6QdHbNfd3Ci
	GtPgqOWCCpOZfO2do05aEi3IM/TE3sr39yM+Xyg3y
X-Received: by 2002:a05:6512:31d1:b0:5c3:90e1:12ab with SMTP id
 2adb3069b0e04-5c46add7666mr98670e87.3.1796899007490; Thu, 10 Dec 2026
 02:36:47 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-18-fuad.tabba@linux.dev> <sashiko-outbox-260613@kernel.org>
In-Reply-To: <sashiko-outbox-260613@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 10:36:11 +0000
X-Gmail-Original-Message-ID: <CA+EHjTyFEdATjV5jRYsa8AtvAieY_qs9axEpEY_EoXST2MVSzw@mail.gmail.com>
X-Gm-Features: Aa3M54p77EKWE8gYSwiTRdSuoTDcp4pplB3URGO9SQjeORXv7oeuGrB9rb6eWVQ
Message-ID: <CA+EHjTyFEdATjV5jRYsa8AtvAieY_qs9axEpEY_EoXST2MVSzw@mail.gmail.com>
Subject: Re: [PATCH v3 17/18] KVM: arm64: selftests: Add pkvm_sve
 vector-length test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 09:04, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Low]
> Should this include asm/sigcontext.h and use the public sve_vl_from_vq()
> macro instead of __sve_vl_from_vq() (here and in test_vl() and
> test_migrate())?

Yes, sve_vl_from_vq() is the public one.

[...]
> [Severity: Low]
> Can GUEST_SYNC(0) clobber p0, p4, or FFR between the two asm blocks when
> the selftest is built with SVE code generation enabled?

Only with SVE code generation, which the selftests' build doesn't enable.

[...]
> Also, the second asm block lists p0 as a clobber even though it only
> reads p0 and writes p1.

Right.

[...]
> [Severity: Medium]
> Does fill_sve_in() leave the upper bytes of ffr_in permanently zero
> whenever vl exceeds 32 bytes?

Yes, it only covers the first 32 bits of FFR.

Cheers,
/fuad
