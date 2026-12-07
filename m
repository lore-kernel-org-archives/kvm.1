Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681594;
	b=2Xh/WJf6n2EUugI43iqJHXsjuxLzfxB+yB8if6aBng8/SJ4Nu2ADdxsELY+kWh6VmkBI
	 VD0IQgH0VS5icv8BNFwfYcNp/GeOf9fex7ft1mNAALobTUv/wwtz/UWmj5msGfE9kHmOM
	 UHQFhP45O2RsgkOSxICaD2svzu+g2Uk3hkSq9Nz5kANsyN3wT/8SCX2g7FXLxMqJASr6I
	 AOUYs2mDl+DJ5J3/zW7wN+tccIo9BWlxOE8YYgxvxq5Vjkh6ven154p7QRm9Za7sSgblf
	 Mrl9svmJg49g6YT1uPdVzcjZa5LkZl4jflwNnN+5HcHanRcb+EhIN5K/M0gZKldOI9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7O10CRhWtOhHxZS0/RhyOawXoDvxTGbrY0jfNSakU/U=;
	b=DD5op7HRzDGdCgq6T3xZrXECpbgisgemAR4Nv6NP0Lsf5UBpwQJRVLFP0RYlmODSrSca
	 /mlS5VQ+WEA+/pkWuwj9ghkimVdaYab21YwfvIiscKQdTN8Gl/j0c/IaluY7sIBNYE/bJ
	 hv4BSQyl+Yfvwc1cU6AhN7EtP+6f4LA0FJWo24Y/bItDjqSPY5izjYV9ZCMQ1ULzXycdP
	 4eoukT2J1bUXFBxugikDNJulwYaYIHQGk+p8+RvHaRb1nWsRaOoAfJMM17iKzyzlg8yFL
	 kdtRgJQWGK2drabZc6Hu2xuHKeAl54rruwkDfHg2BGzfY2WwP9wdHSCMxwDFXeKrd9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Sd8czA/C";
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C235606A33B
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C235606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sd8czA/C
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso165075a91.3
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681593; x=1797286393; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7O10CRhWtOhHxZS0/RhyOawXoDvxTGbrY0jfNSakU/U=;
        b=Sd8czA/CQmglFuLaSIM/YpfmStMh5YGp65YibHqIR1iNRHuppDdVRpy+laE9y/WS/V
         JKljLFSbG+CUhRmjiacBIlk6nMqKTKl4DVlTIHzef9iRWYk1hK52PGBnONnGvadJO6oG
         +2pczg2VNRDefz3wTwdSQv2cm+cskPCleKLD9eBmrhgFp+qAjN6S+6gFumMHFOL7Unb+
         55VRgx9uS/YlJbaV+lOgmHxLd++opBjXedwkUeiyRku9gmt9n0OA7/7EVFxZkRCE0GOQ
         xUOaHYGjWygxGRenuI3iBejMF3ZVfEFzMGYo1i60F7FDPBXDnYgoa5kDegRcsLkuNrF3
         Pgfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681593; x=1797286393;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7O10CRhWtOhHxZS0/RhyOawXoDvxTGbrY0jfNSakU/U=;
        b=SU/94P1hbuogO24m5KX2jamAtxVqV7KPvB9i0W5mLf0z7jlq+tQjJV5nmr5ogrtCVR
         PP/gK/cgABkLp1H0pwSAhmSID/J3x382Kq5hgjvee1CRPAW6prWl+d78Gb5mMGaDOoHV
         ACbRN3SY89uuhXFfhCOhoydp1MNWJ5EMDR0HHpsR2MgV8fjswOkJKO+GAyAUYTc1E+z6
         fuz6CDFBPQuDSWEweQTxOqxNrHb0QqIv5Oeq6a7OoFzFSDlCOXAB0BMhFquTlVvtP7GZ
         11XceQ+H36zEnl/+LQUcu+4FQUEOKep5V44uMBSXe9JkIpdhL2Kw4IQHgZ6x4ZNwPmxy
         5r1A==
X-Forwarded-Encrypted: i=1; AL+hErFsCtR/fjnXYp43cUHEZYXsX1bBr4xkLaciQ4/p7G3neL1aRDk819JrYE+Grm537KUGAVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uECRZcelvbSPROgEphwf0z1EwgpR4RQWQkdOXcBKDA03MT7P5De
	zrqL3sODKUiy+y4DI+HOe7GByodJsAFO80wdbCQKYLbACRmU8Blxmt27LLVqRZ26qFsT3rCh7qi
	Wfubxdw==
X-Received: from pjbqe16.prod.google.com ([2002:a17:90b:4f90:b0:3b4:3183:3616])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3c86:b0:3b3:fc1f:a5c4
 with SMTP id 98e67ed59e1d1-3b5e06924d6mr10230884a91.20.1796681593332; Mon, 07
 Dec 2026 14:13:13 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:09 -0800
In-Reply-To: <20261123153238.1036972-1-smish149@asu.edu>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123153238.1036972-1-smish149@asu.edu>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668107999.57624.13231543640297473648.b4-ty@b4>
Subject: Re: [PATCH 0/2] KVM: Fix lost dirty ring entries when a vCPU is preempted
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Siddharth Mishra <smish149@asu.edu>
Cc: Shuah Khan <shuah@kernel.org>, Peter Xu <peterx@redhat.com>, 
	James Houghton <jthoughton@google.com>, David Woodhouse <dwmw2@infradead.org>, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Mon, 23 Nov 2026 08:32:36 -0700, Siddharth Mishra wrote:
> A push to a vCPU's dirty ring can be interrupted by another push to the
> same ring when the vCPU task is preempted, which leaves one entry
> unwritten and makes userspace stop harvesting the ring.  Patch 1 fixes
> kvm_dirty_ring_push(), patch 2 adds a regression test.
> 
> Found while fuzzing. An AI tool helped with the analysis and the patches.
> 
> [...]

Applied the fix to kvm-x86 generic.  I don't have bandwidth to review the
selftest right now, and it's non-trivial (I'm not entirely sure I even want
to carry it long term).

Thanks!

[1/2] KVM: Disable preemption while pushing to the dirty ring
      https://github.com/kvm-x86/linux/commit/8edb2a45c382

--
https://github.com/kvm-x86/linux/tree/next
