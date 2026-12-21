Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868110;
	b=CaBD2hOeUT1Vz/VKbBBxcqsbESg/rp8oNn9lRzfPDbQgEI2QqhKsz8LGMUIGu+moJoFE
	 OYmB8uwBeSnTps2GGWzewe0eaoMOSz6lGRfwanTOAKf3a1GXbtvO+rcWRg9S5Z/O+gmjP
	 sqbTSVDq1X5nJt+RBlDu4k9L6PmMdtz0+dSlITQRo7eBbbYST/EdjdKhrUGtxqZVYVe+v
	 TmgKi7GFRGpFdaqMjklkMRHVsylQz7jo2f6SwD7m/2F7Ajc6Knl1nNCSpe8PK9qcux4Q0
	 aMHKBCWtIQEuC23oszI7J3ct5Ovu/IRWbG4IWWfJIlZ/DhnNrjccWNjsDDh+dLklKoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=aZR8y7KvEM3EKH+9xM5xCt4K6t4rbckiEQM8CF/T6No=;
	b=zredAwtx+0HDpwyIf1taA+0VSXAJb9kYhiF0VoN9mEG4ReVFbQpkFTbfjDB7BOLq/VFy
	 qhQq25awlC1D0FuxuNxAVl6g6p0hloiqTJZv8jORf/l+XC+ut9QvZ667tDx+FL0+dElEw
	 R4lYC1AaCSQg8i6BF6zbmjaiyOpzbOIo8K4jqLCqYmeDmxOu0M2uvoCbZFfpnJxY+a6+Z
	 pi/zkHzFHZwML79ToPw1sRiF+5PkLG4XcfG2t+nMAtAofLdl4MaNSkfVRQJyb9+d8SjG2
	 qzTz5YYSifsccUrE0qNX1INr5nT1U7z/6i0YSsmN7VQdQGrECgbExxrrz9Rq0poMT9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lumi7qdV;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB56606A336
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 15:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CB56606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lumi7qdV
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce13c91257dso3061654a12.1
        for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797868109; x=1798472909; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aZR8y7KvEM3EKH+9xM5xCt4K6t4rbckiEQM8CF/T6No=;
        b=Lumi7qdVteiaU1chliqAb9pOsKle6uEn+BALYdfn2wwqKICSKs7YI16Y9LZLx/HFz+
         k/67vUVykLzIu72V4J/vVdKRrrvaVfhlaMgG5XMHcRpCKp7jBtMOlFJO/e1utIGNJrTw
         p7iIqDcbRhsCY3MKaZQpcWPKjZuTARNsFzQqzAHWaIqY2jJWAsYbSiTnfeZSIiDpw496
         SfAHvga+hij+lXFxCZ+txyToT0COJ7bfqUSzrjP1xpm6//AA2xJtDxBMp1zHtuCXop4l
         zgGPXUwM5LbwOz05ym4XNQZpdLm22zHPgjagdRoeoO7OPfwrdaPq7HGBph26sRL5jL7w
         1sUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868109; x=1798472909;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aZR8y7KvEM3EKH+9xM5xCt4K6t4rbckiEQM8CF/T6No=;
        b=QbagAwRwknbhPFZSM1wMF1StzPoMRBVRJZHLyYaPTOj3nBgnxvtti576C+hdmYe5dx
         i2nNWmljpv9TPjsoIM02EkaNxFh8J0f36z41mB6kSU0Ctd0K3tRfpzCqDqGd2+XU5wzO
         R7FbGUr2uj/pYbQWfmJCPOm/6mHiUZdBXT1mWJQnNO9tA2K8+ObQA8F+yqONLTgcCLhm
         6nLTgYxGd/omzl6kQltyNWUvB5aSwFYrI9Azau4gUJ5YCWqK+D+WbTLER+lqXIFxco63
         5aIdXldlzh/MVgKuDVqscxwLcE8fSFH41dXTV5cLAhvz2tnt7eMSNz5/75BYn2vtuhsd
         iAgw==
X-Forwarded-Encrypted: i=1; AL+hErEZBcRwhiUwu+DJ3rzWoSq/+7BuRTTudXX9AavRmVEA5muNdsCgsy7aJvrSJ/CtwqkHs0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPYJYfZeKt4Bl5+GV6t/4rxxqzmoeAKYL6vZZ39KI97yTcqAgp
	AjCTl5WSC303CHWPIUt5qIeZgaWauoEnpJ9IZ6kLnAe1JMzc58wgORxtcpwTYfJLFdboRnKrPSk
	BQ6Z6yQ==
X-Received: from pgac28.prod.google.com ([2002:a05:6a02:295c:b0:ce1:c6bf:9254])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:9192:b0:42e:1cc0:4535
 with SMTP id adf61e73a8af0-42e1cc04815mr3662503637.74.1797868109132; Mon, 21
 Dec 2026 07:48:29 -0800 (PST)
Date: Mon, 21 Dec 2026 07:48:28 -0800
In-Reply-To: <20261219160828.4102526-1-amirmohammad.eftekhar@cispa.de>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261219160828.4102526-1-amirmohammad.eftekhar@cispa.de>
Message-ID: <aylKTDwfDt2MyD7W@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: x86/mmu: Track host MMIO mappings VM-wide for shadow
 MMU roots
From: Sean Christopherson <seanjc@google.com>
To: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
Cc: pbonzini@redhat.com, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, pawan.kumar.gupta@linux.intel.com, 
	amirmohammadeftekhar@gmail.com
Content-Type: text/plain; charset="us-ascii"

On Sat, Dec 19, 2026, Amirmohammad Eftekhar wrote:
> This is the second hole in the MMIO Stale Data clear on VM-Enter, next to
> the one in "KVM: VMX: Don't disable FB_CLEAR when doing the MMIO Stale
> Data VERW", which I posted on 2026-11-24.

Mails are archived on lore.kernel.org for a reason.

https://lore.kernel.org/all/20261124180613.1693632-1-amirmohammad.eftekhar@cispa.de
