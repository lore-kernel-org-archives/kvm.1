Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897820;
	b=p+uG7E3dod1kp/zJLG5mN5Wcoj/PSNBsxZFsvKCd2Kim/CcwoJbQzOjFVGVbILYITGqo
	 IUkH3lWCck/1F522JG2W7h9JDI6MsTLG+xSUAeMChYVUR+xt3HLI1vR6go5lv9Dvsm3ap
	 0TJwAdYDQ2i4MpXhjxVKAv1gCm3ZnLQtvVVDP1iRdSIDYblM4aBmiRNf19UwDQHX3Gfa9
	 KVWa9KsWsQ+Ak9NuvKieU0m+xblJdvxRJ3rv4RimdDGMHrg/w7/4SfAHnBjlKdfpX4jOj
	 AuOHWHxS12WuQE0YCeVGkoitfHUwisVeT3SEugNZkefizq0Qc4fAf4Tc3PsjOIBJ75g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897820;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=FPnYrYNXWD7zqkoJrNniNxoY9c5MjClCJI3FLbzTvEE=;
	b=2V0tvU/TZ6BzuRXpgFroIkjrAoVGIAnXSq+O+vc1xq3EH/jerU5G2jB0sBnoOU1TI515
	 vsArfQgOUrOJDUtsOOupSn8OzpKwtj7N4X7arYl9+4AgiDCn5mQTY13S/rsIKWxU70vvf
	 21VsQs0bXuWSuIoMFoP5H4qCS5s+hv7GloO2JKGfIiyJtCwELz5fzfdSRjQ4cWQnkziZv
	 EFg/8osMVQop/Nb4SdLSW/QBRhDdQc5UmhXtuHunDTEcWc/R2vc7uXsbe/M97NX3Pw1Xd
	 YIwnSxhBRDpAsV+4yA1Kgt8qNufLEbAc178Z63kduQAHCshYWe7EypUXUSIpDJMBtJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QiZx0Qmb;
	arc=none smtp.remote-ip=95.215.58.191
Received: from mta1.migadu.com (out-191.mta1.migadu.com [95.215.58.191])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696A2606A681
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 10:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 696A2606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QiZx0Qmb
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FPnYrYNXWD7zqkoJrNniNxoY9c5MjClCJI3FLbzTvEE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796897817; v=1; x=1797502617;
 b=QiZx0Qmbwc9pxdRVOjWDuxRZyBafYKwtSsQxHdT9/JtfkPqnTnK5nNqWIEQkjLB24v48BaBJ
 d0guqqupg01c8p/8m33N8+KGt/25RR+Te6FbEwG/TwUCBLXdJgnMQJuNv200Xkaz6WoH9qc/4Df
 cUjqQhs3k1rNKcVfsOfb2Xv4=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 25f9c8b1cc108452;
	Thu, 10 Dec 2026 10:16:57 +0000
X-Mizu-Trace-ID: 25f9c8b1cc108452
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso5383e87.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 02:16:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFhC44hmXEp4bK7WZwONQX+nF1fD0PTIoIpJ0awj9PlXHBOo76RtU0ZHtBZsrr7Zg9MSFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmmXxBNiREdU6WS32tWsZ98NH5BTM9L5fIPZo9PA1zjpMO7q1F
	294x1NkxqikJBbM56IXjRm4JBkMU75nBh+3ztijnDT0Cs1Hkb8Etw1/oHePeNwaa1AuIRapOrae
	J1/Tigr+tLuYUpeN6trs98LjUiHW66LWE55585mVS
X-Received: by 2002:a05:6512:2313:b0:5c3:9bc3:cd29 with SMTP id
 2adb3069b0e04-5c472a4318bmr81912e87.6.1796897816356; Thu, 10 Dec 2026
 02:16:56 -0800 (PST)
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
 <20261210083513.2257593-10-fuad.tabba@linux.dev> <sashiko-outbox-260584@kernel.org>
In-Reply-To: <sashiko-outbox-260584@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 10:16:20 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzEgZFRFd=M7JQxncLAJRBHTMByz+e2yS8o0V4aGq+x8A@mail.gmail.com>
X-Gm-Features: Aa3M54rosr5JNanv71R4irhYiIxC4fqJvNXNqOJ0RWesORaeaKdRIN1BE3wprDc
Message-ID: <CA+EHjTzEgZFRFd=M7JQxncLAJRBHTMByz+e2yS8o0V4aGq+x8A@mail.gmail.com>
Subject: Re: [PATCH v3 09/18] KVM: arm64: selftests: Add pkvm_mem_share
 hypercall test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 08:54, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Medium]
> Can PRESSURE_GPA exceed the VM's IPA space on 36-bit IPA hosts?

Right, the memslot needs a 40-bit IPA.

[...]
> [Severity: Low]
> Should hugetlb_free_pages() subtract HugePages_Rsvd from HugePages_Free?

Yes, HugePages_Free counts the reserved pages too.

[...]
> [Severity: Low]
> Will GPA_BASE fail hugepage alignment when the default hugepage size exceeds
> 1 GiB?

Yes, it would.

Cheers,
/fuad
