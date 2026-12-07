Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681935;
	b=pvdhMmUZlIE/f2Duudqi/RWmq6ELIqs9WBpt+RcQJIJ+0u1C9Qd1K9fwaCmSM4IRvWPA
	 kZa01RvpU+NyNRLEBQrastAooSmYdQzDjxYQRoKvxOXlWWYioLLeHodwMWRsIT4y06Yzp
	 iwlcym98zkpAts5PfnKlp8BOScJ3BEByFHFlCFHwP1NQbxu0YOEkkD8565fijzat0OwxU
	 COGOBjovpc/hlQuJY4+7aGS5ZyxS1tWuNQ2CqPy0MY6Xv19yD6rjKfZeoJLYNQIt2UfKb
	 DXL9l19gGeJV7R16JZkNBY5AllZZUPIAcsfgYgwfx2zTtx2LPp37kIHkQgittfpRVRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=g4GTCogE5ZipLJZdRC6gSRtILXmYbiP3AKelEn/ZaI4=;
	b=TL5bjfqESlipuWQ5a2c0Us5f3dM+JBd7TG5Y1eP/dxMgMO8ZEDZVE1ttXUzIzHAxXajG
	 8MmRHh/tuIyFPWhsbAziqQC2v9V93ziZ4zqL02Pb/60XT6l4Fy3TBWuPcNLHzl6wjC+xA
	 1x9yVq8vMbxSqfBvMYgQGDyERXUSWrPyrXwIyygpVqSWBHrenf1BuSSSUbv7VJCDL5WCE
	 iE8HQW7uhTbYB9X3t6AKqCMgwyCbh3Y7tFwQ+qqXNaikX6c+xj0HNv8K5lpHeuH85O3ae
	 EZz3WQH0DnmXFDir44PYjJI0wJjunQLDhpNgMTJbpPj+KnDGgSoV5r2vLLQzffMv64Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BGRGxM8x;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866DD606A32D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 866DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BGRGxM8x
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so5038154a91.2
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681935; x=1797286735; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g4GTCogE5ZipLJZdRC6gSRtILXmYbiP3AKelEn/ZaI4=;
        b=BGRGxM8xcGR8GamxB8vMS4MOBoHul1Y7cbWbzyXmY8goeZJMVLfIPi6DaKcN/6VQhi
         /kjZ+xTlBjiks7NAEDP/A8iukGvw7i1ttrZjjgMaDPmBirw35dLSW9AtefpP2SQhQ8RU
         VhrbKfa1sekbs+52AUjADs5zri4juN8us0GRyHdZOrJf5yaB2HMjMEDh4FRsFdUcnAF0
         zIUDTX7dbiUHAteqW2S/Y8IYYeo62F0B5ICih1y9UDDIN3UfUxOIMBY28PUYffdQ5c5c
         oDBk3q6rHBnjwzmtogZju5V2+wjP7vTWHdt9gKUFgyf0sS+1b/Fmm9fW1G0bWTktMwgH
         JchQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681935; x=1797286735;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g4GTCogE5ZipLJZdRC6gSRtILXmYbiP3AKelEn/ZaI4=;
        b=g/VGGbTaevlnzHhbypwOSmO6h4OFy8dUakG/tDByDtJOFvkwn5PUUMjju1kDzOAYJs
         8zjcoK0EXw0nvgcFP6UEU2i9GkSkp2Si0Eyb4BCUrm5wMW33DksS+ld3zuyMXhP5FIlF
         Z3wjxoX54BSfy1nlCENxQnTZwLvvbCwQAUS8r8Osex0hRdPWOaFZNw4vD4WFg1fQljsW
         PPBmAMUUnO0uEAbQNp47vGKUbmMZgEzJy2bTX08TLZPJpCHJpgpOIuUNdMMoVopEPtio
         rAV9Nq+31K8HJsccZGUQEvUrwkss4PIWHkLwU4W8WgdUI6BxNeivVo71dz/LLi+rYCX1
         YHJw==
X-Forwarded-Encrypted: i=1; AL+hErFm1YyL7SPPYfAE8Bn/epFgJZ5BtKfCe8019FoxZm99ooHPgRLVwxi9s+7wn7CbSHWoUeY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGC1oT2pZ/FTfuHsivYk9lsYkXMtZTgjOrt24Kbdd1Bu9pc9AoK
	Z8WaKbBHJHavko5aFLT8WMs9VXmOKg95k02PG7yNpXyfKvOwaAgREjw9Vu4N9RC1fhVzn6Jyk4M
	Hi7JveA==
X-Received: from pfdr19.prod.google.com ([2002:aa7:8b93:0:b0:89e:21d4:190c])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3bcb:b0:3b5:dd3e:91a5
 with SMTP id 98e67ed59e1d1-3b5e067ec1bmr10752601a91.33.1796681934720; Mon, 07
 Dec 2026 14:18:54 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:43 -0800
In-Reply-To: <20261112000200.3005587-1-jmattson@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261112000200.3005587-1-jmattson@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668146203.61027.17213546914473919353.b4-ty@b4>
Subject: Re: [PATCH] KVM: nSVM: Mark VMCB_CET dirty on active VMCB in svm_set_msr()
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>
Cc: Yosry Ahmed <yosry@kernel.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Wed, 11 Nov 2026 16:02:00 -0800, Jim Mattson wrote:
> In svm_set_msr(), writes to MSR_IA32_S_CET, MSR_IA32_INT_SSP_TAB, and
> MSR_KVM_INTERNAL_GUEST_SSP update svm->vmcb->save.{s_cet,isst_addr,ssp}
> (which resolves to vmcb02->save when in guest mode), but mark VMCB_CET
> dirty on svm->vmcb01.ptr instead of svm->vmcb.
> 
> A stale VMCB_CET clean bit may result in the loss of those MSR updates.
> 
> [...]

Applied to kvm-x86 svm, thanks!

[1/1] KVM: nSVM: Mark VMCB_CET dirty on active VMCB in svm_set_msr()
      https://github.com/kvm-x86/linux/commit/329e201ca10a

--
https://github.com/kvm-x86/linux/tree/next
