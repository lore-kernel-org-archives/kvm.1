Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242154;
	b=uG1W410zALTSVqduPxpG+X28NtH9l0OQGpCC4dLrJMhL/0sYdK3fHn3JisjLu7SST2Vq
	 Gig7jaW1CILa/vezugai+AX3vMKMYHcQTtAAxhyVqNvMYo7dFFFU8y/+KwT1nzCb74PyD
	 9G7yA1pUOro0pkQ6kOFWLTCAanejEuewKN7Q8Rk9Ig3T3s8zVCKea61JVgjIrd1mo98pn
	 twa+lnnfvh3dixMsSNkDHu3AT2hinv50PS1Lb9YUYxEHQ4h4r6Egr/bIlTgTtGPQN0Fbf
	 EPRWvE/fnb2mbIU2/LsMFop3jRZsC5BKnozgf3zUjvKHc7KUzXv5Ho8MompHxRJF/2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242154;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=aDT8+YfPQdzAnA6XUNO2bpo9LPASZK3f9fF18ztF8z0=;
	b=vG3541IsaZQYADc1ga9DTRXmzt7+iqO5Q/nXvip4FJw0Jmoq7tCm9x0h/qO8BTEE5Q1I
	 /rSuW6Wscm8q/ESrxAyo9+S3/KowdAB6Dizwnm9Lmdp7idOoaeIHyWkRFNKeqmJRudTSU
	 //173KL4uOXNC8gv7Nt2xYok0oY2O1CzNRJlxwlL+/qfs+0Cst9dpD+iZBQX9eHh72o9X
	 hCQdTd5gU5+gX/x4wLU9FwjuCffWKplKrzuDMmLqvMIgO8vcgoPe8i14HGSh09zVkiFEq
	 Pz3F3UdbXpkUtYs4ZXrMRRo1i7a7FRydrCV7k8ifvtSma2gfqCIU9JlFk9r/BABKADA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MXPjkQFN;
	arc=none smtp.remote-ip=95.215.58.26
Received: from mta1.migadu.com (out-26.mta1.migadu.com [95.215.58.26])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 935A6606A329
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 09:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 935A6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MXPjkQFN
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7aidt6LmjNAFuVFQ8EyN5lCgvlf7GZN04F/y3/mLm5M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797242151; v=1; x=1797846951;
 b=MXPjkQFN/Txx3nwI+c638YwZ2R5DRszSsbo4cYAvlWGTuL+f9sxv31CpC00yhwzuVIxcr3lD
 ZTul0KTRM4cyxPNNCgTxaYlBovSfxB4AW1tOJgFKPIbrmJjpofyYT+q3OYjZqO/J31LVp9FzumB
 /t6uUFQbSW4Hut2dh5Hg4fek=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3b66f181571ade15;
	Mon, 14 Dec 2026 09:55:51 +0000
X-Mizu-Trace-ID: 3b66f181571ade15
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso10345e87.0
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 01:55:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEGL3ODgbfTICMOEc6A9QvfXDl6yMzPeGXySbLmvY8hW2co0r1FaRecEepGwFL8ztH5tm0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjWt1d0lU/rxPkdhbSB1GYvA0Pco9xRFlluX6fugoeWdUn4XmR
	OoNdq+zxVYoFmM8SgN0LMMNynRlG/aoT+A/g+Iqbhz0IYILe8MKTYzGEYSSFhfjbDGlLLm2lMcz
	C4eKnWuekXi+V2ZLF2h5JB/jU1zxpJrqlmYOoXaEl
X-Received: by 2002:a05:6512:1048:b0:5c3:a525:759 with SMTP id
 2adb3069b0e04-5c513301abfmr128384e87.31.1797242145587; Mon, 14 Dec 2026
 01:55:45 -0800 (PST)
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
 <20261214093625.3652669-3-fuad.tabba@linux.dev> <sashiko-outbox-268211@kernel.org>
In-Reply-To: <sashiko-outbox-268211@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 14 Dec 2026 09:55:09 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxWHezpL258xH1GeftEnsg5P_1e2LvbbehOMxwPGB0N4g@mail.gmail.com>
X-Gm-Features: Aa3M54rNY9fg0_IkRw5-Am3W__QmboeiJ5Vl7tcArra8t2LlIWkLtX-CFjxOLOg
Message-ID: <CA+EHjTxWHezpL258xH1GeftEnsg5P_1e2LvbbehOMxwPGB0N4g@mail.gmail.com>
Subject: Re: [PATCH v4 02/18] KVM: selftests: Allow arm64 tests to create
 protected VMs
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:48, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: selftests: signed %d format for u32 shape.type in
>   __vm_create()
[...]
> [Severity: Low]
> Should __vm_create() also update its pr_debug() format specifier for
> shape.type?  Now that arm64 tests can pass KVM_VM_TYPE_ARM_PROTECTED
> (1UL << 31) in the u32 shape.type field, it reaches:
>
> tools/testing/selftests/kvm/lib/kvm_util.c:__vm_create() {
>         ...
>         pr_debug("%s: mode='%s' type='%d', pages='%ld'\n", __func__,
>                  vm_guest_mode_string(shape.mode), shape.type, nr_pages);
>         ...
> }

No, that's an existing debug print, and it's compiled out unless DEBUG
is defined.

Cheers,
/fuad
