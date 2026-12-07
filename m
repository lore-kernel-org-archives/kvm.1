Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652960;
	b=HzZqNW0jux8IxFUGqLNS7bTw3StdenvGhqZEByt6s04C8rK1EfFOsiHQc6Z/yNeynzc9
	 pFJX0sFJdy5rDfFAmMWwi+TXXvMpxFked3y2iPP1LIbWcBGxp7vOHHv6hwycLK+Z5h2DD
	 wIsUTmngo6NAfjh4QD0xLACU1H2iHfIqOVEDnje1o+MMh8iaZlug0nETqYLnZh+kaBhid
	 s4FV1PzJd0kshanx/1c2CnBaVBwtBz08RIGSqnFvqaH5Y5s/ZrpZWAa6cAQg5AIKAl3uo
	 P73RdDNh9dvi7lzp+ITeonLbqAfc4DZ5xQLR0z29SH9s0n+Q8gyFFMbg9JfrxIf1hyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BaLk9c2L5cnupZ2nWE7muKaL/26P4y6NZGpXT9YY7+E=;
	b=TxbZYd8njpEk88HrQDUhGLAHa/i3ch3YkbiHDhO/7itulc6Z17z1TH4vtR2qMo4iv4XU
	 nxdOaoqcSdgrfsTAT/Nk6U1o18vBkI3xiU4tPTBYSrRmYuE0n9/YDVS5dSDSIqxpyiBpt
	 0nD23M93vWXosRrEZDaqxUgXwuTJCGOoWDhn8biE/Dv+TgRmGtohKBhapN0j/njiG+rX0
	 Izmi1758WGwAxWEyB/Djh3M0ix2ISdFFhsoItUueSQ3M3zLSylTSKg94pwh2NTNS7FeLt
	 GJKoDDPoLZcD01ogZgh5Z4/eBlp2kl5sOpsFaop2BaNKD1gstZsF8j+9yvIvp7HmQmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jMZcJoLi;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF1D606A33D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 14:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF1D606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jMZcJoLi
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso1965384a91.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 06:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796652958; x=1797257758; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BaLk9c2L5cnupZ2nWE7muKaL/26P4y6NZGpXT9YY7+E=;
        b=jMZcJoLihJqwUWNPN7bPVBUqAL1cvHjmLjDf5QUavjkidI/c2AYyEXTzYVyu0RC81S
         Qw6WK0gO02AC/QgtCYFqobHmRzV0CdC0aPsaa/crN9NBh2m9O91dmVBhnbnfykkJdyqm
         /x29QvVOS0hlVcgwf79Zkfw3x33xdy02fr3MhePuqoStHtJsAnrdZ7XfcUhCYsnHky2/
         QDPgedeoUUx3obrkk0h8H17oNJa9xyseiByu/dQnI2eaSG/kmWWGx8eIMQqiF81fwG+o
         yEe4NuruBXQpc74BlFt8TOoVdTA1r9WY2mdNjodGJjKapYdQdxJVMtEquNYBSb8K3ugB
         XwIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652958; x=1797257758;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BaLk9c2L5cnupZ2nWE7muKaL/26P4y6NZGpXT9YY7+E=;
        b=jkwuRsxijap/crFnxxIVgHLwK1at+HBkMfj67IIy8HZDWShY2nnfciYoAZu7bvBvcW
         uoMEWouniRWF2yXHoTZiNC2MRPxTD3t8PXmggAeKPrvBm9Dk5/ppwgt6ErAK35wDtmKf
         XJ3E6GYSRVL6grY5y5YnRK9piRlUCth0sWvnjwvMXXSUYVWzRedmXOVkKYiCOvSFBRkV
         cuw+clXz9QhkhpQwMHtUo5ZfJgtKJS9ualEy7DzwVonzFK2urZUnklkAQUbJSmb4YN+N
         r0SJijkOc/fVjF7pKnJR8wtZKZ2ixvqv3e9obXkqlQwOVlXw/VgsS6aOgAa5BDCWcvMu
         UvfQ==
X-Gm-Message-State: AB4q+uECESAevdVV1L3qRXKjBC9KERSanV4Br3356/HhY5x+CCByV83t
	M/f0O8us9tM6Uh7jXK+239zr1IWqCURZOKh06m023hJS9LfrvNr+GnLZ9zc6LFvpaL7SB5Tr93Q
	kRncl8g==
X-Received: from pjez9.prod.google.com ([2002:a17:90a:149:b0:3b4:c0b:389d])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4d0d:b0:3a8:337d:228a
 with SMTP id 98e67ed59e1d1-3b5e05491d0mr6136748a91.6.1796652958296; Mon, 07
 Dec 2026 06:15:58 -0800 (PST)
Date: Mon, 7 Dec 2026 06:15:56 -0800
In-Reply-To: <20261207060851.53832-1-weichen.chen@linux.alibaba.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207060851.53832-1-weichen.chen@linux.alibaba.com>
Message-ID: <axa_nCiyy2RwQGs_@seanjc-mac.roam.internal>
Subject: Re: [PATCH v3 0/2] KVM: x86: Fix stalled descriptor table accesses to MMIO
From: Sean Christopherson <seanjc@google.com>
To: Weichen Chen <weichen.chen@linux.alibaba.com>
Cc: kvm@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	x86@kernel.org, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	srutherford@google.com
Content-Type: text/plain; charset="us-ascii"

On Mon, Dec 07, 2026, Weichen Chen wrote:
> Fix stalled LGDT, LIDT, SGDT, and SIDT accesses when their explicit memory
> operand maps to MMIO without a backing memslot

Why?  What is the motiviation for touching code that is technically broken, but
is almost never used in practice and has been "fine" for years and years.
