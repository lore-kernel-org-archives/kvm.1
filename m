Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898435;
	b=2ZlXTC3PZDnjTW2d3WgIxH0wbBIypHN9ScrboXg0Mag7clk8OFp/PwYci54nntfqAhr6
	 SJCMmbUVRZvigiKDRu+LSIi8ap0JhdlArORJCqD7HquU4IeYsHOafsVvnRktbEGKKLvfD
	 RF1uM01LUMcww+tK4tk2yfDpY9442AVAl/CnXFGnqFvvclSv6OS9BMn51k20Auq/OWEyv
	 pGBPS/XUoMwfsbn4JLre+nrm1SoY/kutbIjCKzjVQusco9GeoWX/IfhiCMRGEU5uixNvj
	 BZFNSFeeD5WY9aGWAO2YTsiNaaL5upLg9aaJmm+jR/mzlhPeRc9iiojk1FX7THf48rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898435;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=s8GDZAzUsqPYG88ja+fLOAZyqbEyrIV9Nk2RzciU6gY=;
	b=DA68t8dwWI2ZUtNCeYNLD3AAWDCVt+chQZRlmKtCnjzKLAuYuc2fviscFsMh0l81yg+R
	 LpqMddrqHRf7HQq6iuN4uJcPzM3ESqLW0+spY5sOi1/1RvHaGsRLfRmyw9YpWEJ73YBfa
	 oTGivoc7dD6RiHCCEJDE0q2CN4eH8mYJH8J4g4CHvWG24SSZ0Lb3eq+Y4Q7dSgGxXMbku
	 U3B3NM11V9xEuA/tA5OljwYNMqkxXhNN23W6GR7sV7toUKtWQhE0yKKNi9x6wOA1ux3cU
	 /NtfbBo3JMq2zKt/OIrFgeR0EmNJ+KEVAB0dEyxFwavVYm0kY/aczKgidPNwVZyYsMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RZvPVJdf;
	arc=none smtp.remote-ip=91.218.175.249
Received: from mta0.migadu.com (out-249.mta0.migadu.com [91.218.175.249])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC7D606A323
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 10:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DC7D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RZvPVJdf
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=s8GDZAzUsqPYG88ja+fLOAZyqbEyrIV9Nk2RzciU6gY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796898432; v=1; x=1797503232;
 b=RZvPVJdfLFyWrk3b1tzys2MXQXqIyol5ONzVMpcCMACa1TUgzDpVaOf0yqHHWeju3DohmAkl
 Eq7j/5AZoaWkFdQTsnBM61w4aEW/ho6neQZzV7f+9KVzer/hpBLkLcjErwFpd+GbdkGg+HsXwV/
 qOUSM3dm9r3HGu2/+Hc/0hqc=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aad5b87efac3a1db;
	Thu, 10 Dec 2026 10:27:12 +0000
X-Mizu-Trace-ID: aad5b87efac3a1db
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c35549daeaso6673e87.0
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 02:27:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFFf5YBbol4F4bJR5HfIhq2fHv24o+F0yB2iLBraeFrZQmSZVa4zw2gZiqwGaHDvWEOUh4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjGkhVRdu0EvtYpQIvixZ+miuWBhoxKQoowCe8ukXHVtuPfhRk
	q+v9dXgC09qAPu13L2sTQ6KPKW2uDpLlni2WqW0CjSHfFkqDN+PXB4WEAW1+k6qiwwiwTC9cP6O
	DeZgtUYnIBkQ/22KUaYaOWUU90LcrBX+uYwAepiYy
X-Received: by 2002:a05:6512:a8a:b0:5c3:858a:6fcc with SMTP id
 2adb3069b0e04-5c4e997f034mr66581e87.29.1796898431067; Thu, 10 Dec 2026
 02:27:11 -0800 (PST)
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
 <20261210083513.2257593-12-fuad.tabba@linux.dev> <sashiko-outbox-260598@kernel.org>
In-Reply-To: <sashiko-outbox-260598@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 10:26:34 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzBi7tAPd0dakT0YzFAkAvhkN6XwkVzYmRTfZnRP4s-jA@mail.gmail.com>
X-Gm-Features: Aa3M54o7Bdcni7EhB9G_HW2GEZUyu9PCY1EtfEnJsE-GsliA9tVzdEfBRTw-mV0
Message-ID: <CA+EHjTzBi7tAPd0dakT0YzFAkAvhkN6XwkVzYmRTfZnRP4s-jA@mail.gmail.com>
Subject: Re: [PATCH v3 11/18] KVM: arm64: selftests: Add pkvm_id_regs register
 and trap test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 08:57, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Medium]
> Can this assertion fail on pre-FEAT_FGT CPUs running pKVM?

Right, without FEAT_FGT the read might not trap, and then reads 0.

[...]
> [Severity: Low]
> This rests on an ARM64 architecture detail that could not be confirmed from
> the kernel source: can DBGBCR0_EL1, DBGWCR0_EL1, DBGBVR0_EL1, or DBGWVR0_EL1
> read back any bit differently from DBGBCR_VAL, DBGWCR_VAL, addr, or
> addr & ~7UL (such as RES1, RAO, RAZ/WI, or unimplemented bits)?

Yes, LBN reads as UNKNOWN in DBGBCR and DBGWCR when the breakpoint or
watchpoint isn't linked.

[...]
> [Severity: Low]
> Does SYS_ICC_SRE_EL1 actually trap to EL2 on all hosts?

No, not without GICv2 compatibility on the host. The comment is wrong there.

[...]
> This also rests on an ARM64 architecture detail that could not be confirmed
> from the kernel source: with ICC_SRE_EL2.Enable == 1 and ICH_HCR_EL2.En ==
> 1, can an untrapped EL1 read of SYS_ICC_SRE_EL1 return DIB or DFB as 0?

Yes, where the GIC supports interrupt bypass.

[...]
> [Severity: Low]
> Can this equality check fail on newer CPUs whose ID_AA64ZFR0_EL1 fields
> exceed pKVM's caps?

Yes, it can.

Cheers,
/fuad
