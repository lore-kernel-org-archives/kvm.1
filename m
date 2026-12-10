Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897469;
	b=vDHosOdIAOXZ7mSymZo7+qJsBG18YJIR3jpME/x1vqyz+EYM/ArU/b8KQz4ngHtI5WH/
	 uj+0VFDa5RHzf2IkDKO0KsvKArHOx1Db6/IR7MppAqPhAxA1uZjr8ybvjOQhi55AFC753
	 mo6TqEPwdLCkhyDWJHr0XTcHzC08JUr7xwd43YFAaDVmrmrSXPkXh2mRbEEDaFVvlk0WH
	 xCXiHqOx/onh0ChZgOnHFhoiGS0mltaD4FmztegQ/uOXoC75//uZmUsadTcVI4NU/EBQo
	 xCIla5KGlVb+7ADWeFrt6olJ95LhiqKAwb8LEjr30tGM5SmGpt1ZoOrTWDBmNlBGJ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897469;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=DGsIPaTG2oEmwBJsmL2KijagcDoNlYXpjCZu+iWSa4s=;
	b=JYHO1QKsl0rWi8o4JeWFlt0SC0QbpXJwZ7/+qb/LWMmeoJvz94t6OyozbAoyR+qUUnOn
	 oCLVkY+f2IhTkNk9aQU6hvho5877UO1/oP8ej1s4OKwR0d5marNqQGuQnez+FX9uIAKQk
	 lNSMkBCgx1fGRpA/wkaaEyLsMTIpEuDUPUezwdDsqewqdqlzZM4jp8mm1HLcGM0R5VFJ5
	 XwZqnpKC1Xnrt9bBtPrGk0dzTZ3WynbBi1fRuA1rVDuDlXHIM7D7fDRUg6jJt7DcmPaO+
	 QW2WbOzWHMPnulZVo4RLxRe3NooCt3kBDwAUWeRrF+Oclc6vAY+Wv7/MezS9ZZsgZlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vUkAYMLp;
	arc=none smtp.remote-ip=91.218.175.114
Received: from mta0.migadu.com (out-114.mta0.migadu.com [91.218.175.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC4C606A684
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 10:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC4C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vUkAYMLp
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DGsIPaTG2oEmwBJsmL2KijagcDoNlYXpjCZu+iWSa4s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796897466; v=1; x=1797502266;
 b=vUkAYMLpyZSL4Lqwg3PTH4RbnFJVIFLhAE9Cqofxb+hFFswD7udIqCcLPxzJFpYtV33p0R7v
 vUeaSafaV/QLpwptWpz6+DfTtJy6OHnt4dDwDlgFmS3dG1D/ybfxv1zVFmwtUlwxmiRXnci6VGt
 +8Wa65s5z2kZy51Y2wHjyCrQ=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7cfe308894f8f4c7;
	Thu, 10 Dec 2026 10:11:06 +0000
X-Mizu-Trace-ID: 7cfe308894f8f4c7
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso9053e87.0
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 02:11:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHyoi8XiAUeT0TTtoF/1pjgRrvIkwPBHbpdnRaCD7tAIdlb5sPMeGrso9KbK9No0eOnZow=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8vILU55gG1YDr2mp2dPQ07EHq20CiXSAPXqrWXzdYQqvKsi44
	h5TPKySBXb/ygdiUnVmzfJR4ys9mJGMj0y+1CD07njpU0cZTlFa+LLdsNPEnmjOCefPcco+aq0u
	j3Yjasvsyw0z2wa5s3ixAtq19iskdqDOLVtNy2qt7
X-Received: by 2002:a05:6512:128a:b0:5c3:9c32:f5b0 with SMTP id
 2adb3069b0e04-5c45af5d6demr88671e87.0.1796897465151; Thu, 10 Dec 2026
 02:11:05 -0800 (PST)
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
 <20261210083513.2257593-7-fuad.tabba@linux.dev> <sashiko-outbox-260586@kernel.org>
In-Reply-To: <sashiko-outbox-260586@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 10:10:28 +0000
X-Gmail-Original-Message-ID: <CA+EHjTznXcYt5r3-68N1+waOhoOWXGyxuMAf-0doF+AKAUAcSw@mail.gmail.com>
X-Gm-Features: Aa3M54oD5hwNvtA5bb04uQCafe44pVxDFYfyUSSWxKGYt3tcPfuYMN-Oor_yKzg
Message-ID: <CA+EHjTznXcYt5r3-68N1+waOhoOWXGyxuMAf-0doF+AKAUAcSw@mail.gmail.com>
Subject: Re: [PATCH v3 06/18] KVM: arm64: selftests: Add protected-VM library helpers
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 08:55, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Low]
> Can GUEST_ASSERT_EQ() report a failure here before the ucall pool is
> shared?

No, the host faults when it reads the ucall instead. The test fails either way.

[...]
> [Severity: Medium]
> Does pkvm_idmap_gpa() exceed the guest VA space when vm->pa_bits is
> larger than vm->va_bits?

Right, where the default mode is P52V48 (a 52-bit IPA and no 4K granule).

Cheers,
/fuad
