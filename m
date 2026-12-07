Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681821;
	b=Qs9upHybkpNKWGY634ex/sXIzRfJ35x5zpt5VtC2yn6Uo9mVuQIcYnoXK0rb9my9xRlA
	 QQqCtEnq7G9Pcyid0wWW2RaI6R/TFsjc8q8d1+g1JYubDnORWWcXsSolpj7Qo/IsD8oPc
	 gTWF9CpP8EtKRB1BP1Ha7gw3T6IdiKxEWZH2urqJDuounx+SMX109iawiMZcdntdr+d9N
	 LcMttVu9YcV2d1ILpsPqI2LngecKC9T3daUhFLD2TjSM+CeKjCFcrqEJzWPa1tHRiIh/q
	 wTQYo0dihzIlhbOtBAWQeNzeXsI7wnfzre2LLKNUWjDigoq7Y6E/3oQ7hexZfbbspvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9/zGYsQcaSTPoXKEtRzHnOIsbRrpFEwLyYapy2IlnZg=;
	b=Gp8x8cvZcpXfESlMenoepHOazRXqnSKLIBIFFEe7Yswr49Aa/3duYh4CyDMuVS8fIyvU
	 KWOe+WVmgsSKXcAvNoo+HsW+GBaWlFKncniHOYbDCFqCvLFh3RJYtqqRywurdqcjXHbwZ
	 iVcW6zcFU0nEBjiQdtxFyZ34lknHwMzjK6ktTDHVUFYfq8N3ArqQcsprMJQvuV9QiLkcm
	 CVIbTwe+KOuIBg4T4H4E+uLF5rsbApYh/vkVZv87nEhq3cke7XxCjHnJMqq6Sp+q1VxFV
	 fn8nycXGlGAMhBcnB+mCxBfZoRub0F7uqySQYH6WKGX/ydgxOSkqhugeZhMroG0JueQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QkGsJcS8;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58ADF606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58ADF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QkGsJcS8
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so5618587a91.1
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681821; x=1797286621; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9/zGYsQcaSTPoXKEtRzHnOIsbRrpFEwLyYapy2IlnZg=;
        b=QkGsJcS87/LfcsMqnrRIm/YHYB2xy9a4U12CO6CNtnEPNr3dvtWiYfooMsbU95uknR
         KWi0nGqxQPMtd/rhRQxeQjx5xb6osiyLsnWJ64+PjxyyzJJBqxORIXaIblss6YD2QvkU
         RM6mlTCBmx4ZhMkjAmqGMvZykEezzlCxJ9zOD/4+bjPHsqMBI83pYXDS0DL31hto7lw+
         +8N9NKWhZ4BD07he4r3yH4A+179aAueXss9eTaVdrdvLwj1oQ7yLNroL2HDjsMcxhHTf
         ATQUKCdRvHugCU3dDY8NADkyrGJlMjN33ClRqleRn3lzlndNai6BmrVexM8FqMMJp/fB
         ZeCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681821; x=1797286621;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/zGYsQcaSTPoXKEtRzHnOIsbRrpFEwLyYapy2IlnZg=;
        b=QU8oFlrMYTMtBrwNXA4+jDU9XkfD6S0/rrHaes9xIFPegeXEu92cVV4iiJeM1Paik5
         S+YJx1m2hJV0FyZ8eQFKanZT0blyLX9vfQT0PQpkOtDsNdINWyw3sSujiELtqaY/qj1t
         Ib5wF4frPI3jKGpKe2xDQIgCjcR6DApFJqsemfTBCIQekJ3HA1pRR+MthKnAuSj+rASV
         9X1bAFmT03ndZ6Kzo/FHIiEFqFZrLTZ6jbeHxvGVvq9lb6qY5yhjTmDYyC7dssl2Z35D
         nHhNxHugqqJwiwQEEG7IGhiZk9EMvkGipdehrvUmyn+JxHaaYKKz83gsRcpQKoVlUIYz
         r87Q==
X-Forwarded-Encrypted: i=1; AL+hErGgRR+HACKzy7DTiWkOW+5HzPFTaXvf3VDm6+YUJsbhgGrzU+6o6De1VFSJEHa8ejOHOWs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/ywRm9hMgVH6nIxQZgDyUohVuXe031b1RmdJ4Gim85Uxrl9lQ
	P5XWq7OJ7niRtHDKJHI7Iv/lzwGzct/IFWHEyyj3sS/PCGDPoM8skS5B+4TavGeIRjsMdJk8clL
	2KYD+LQ==
X-Received: from pjbmu1.prod.google.com ([2002:a17:90b:3881:b0:3b3:a2d4:ce8])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:584f:b0:3b1:ae88:5c31
 with SMTP id 98e67ed59e1d1-3b5e0692f56mr11018509a91.43.1796681820606; Mon, 07
 Dec 2026 14:17:00 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:24 -0800
In-Reply-To: <20261202052754.3170526-1-yosry@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202052754.3170526-1-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668115317.58077.4920571211552349159.b4-ty@b4>
Subject: Re: [PATCH v2 0/4] KVM: x86/pmu: Always defer PMU reprogramming on
 nested transitions
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Wed, 02 Dec 2026 05:27:50 +0000, Yosry Ahmed wrote:
> When Host-Only/Guest-Only bits handling was added [1], we went back and
> forth between deferring PMU reprogramming vs doing it synchronously.
> 
> Deferring all reprogramming is incorrect, because on mode changes (e.g.
> VMRUN or WRMSR(EFER.SVME)), this would only update the to-be-emulated
> PMCs after the instruction is emulated, which would count the
> instruction in the previous mode. Real AMD hardware counts instructions
> in the mode they retire in.
> 
> [...]

Applied to kvm-x86 misc, thanks!

[1/4] KVM: x86: Acquire SRCU read lock in KVM_SET_SREGS[2]
      https://github.com/kvm-x86/linux/commit/516ae3c94a8f
[2/4] KVM: x86/pmu: Recalc PMC emulation when deferring counter reprogramming
      https://github.com/kvm-x86/linux/commit/a75219a80cbd
[3/4] KVM: x86/pmu: Always defer PMU reprogramming on SVM nested transitions
      https://github.com/kvm-x86/linux/commit/a91966fe9f2b
[4/4] KVM: selftests: Set EFER.SVME via KVM_SET_SREGS in svm_pmu_host_guest_test
      https://github.com/kvm-x86/linux/commit/a4802359fd74

--
https://github.com/kvm-x86/linux/tree/next
