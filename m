Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395128;
	b=zdKBm9K1BuUHKi2326u6lbRWhPk1DzYS3Izl9YdYkSZz1ij6623zAcOtIP2uDDEiNtcm
	 D/s5/TugAkBKO7opriITvAFWt1BO/gJDwUj2rSM2Ry6HdxjwJRX1f0iqWQy951VYi/9wp
	 6HQ0DJhgLMMZ3M1szv7Cuh/UyRq9h9+RZUmTBvKZqtZQ48fPLc77BLfHXky+6Luv3fIGs
	 GyhampjFoJLtlA+rYf7G2AdglAewn6QYoVX7EaH23IH29hiJLGrcJmnzVELxD/ir+r/T0
	 koy8x8tH5EQ7zn6jhsj3hn+5Qbte0jwK9zbTswCOT6mh1yRJUE7xNvXI1s2T5apf3Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Reply-To:Date:Mime-Version:X-Mailer:
	 Message-ID:Subject:From:To:Cc:Content-Type;
	bh=pOtp8rhWMMOrDVB6UmSnwFjt+86qHS42cPlIIdbNk0M=;
	b=jcAaiCwpssVqd0n2DWGNpaP66FsN7fk0JjRrSSdtjwBDT/P/TI7x/TFuj4jYEnHK1kcS
	 pFPmdUELOmaeFUvpEmKAxAhQ3uJk5E7r5evJ9CZ/agJuDNDEqtzjEsnjLvOEz1HDKHA6u
	 Vsm+kSAl0aV6fLNKpVqEkyU9GmuRKh/BZdfMlmSnnx/cP7XEMzCvs3QMWxY3tNQui4p8Z
	 XIx2Nac+MpqcsLydvt3E652d/PKebBekjRTWJB6eY/KKGQDm4VNBL80WD44uqtjcSVd8b
	 e1RlovqgL5ohfCGkaPq/ZbrULHXfl4pPSZO8kCKAURlYf62+AuxRUi/VUumNVCIHafw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ihXCiztk;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7310606A31D
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 04:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7310606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ihXCiztk
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b94b4d05a7so338679a91.1
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 20:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797395127; x=1797999927; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :reply-to:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pOtp8rhWMMOrDVB6UmSnwFjt+86qHS42cPlIIdbNk0M=;
        b=ihXCiztkcLEMagFsNskWfSzqiRRIBnmRZ1l2lxdPSMjGf3iN2W7p7uTH57sr3a5SXG
         3Bx3cFeq+z4Em+7uIbfkxjzQbPz50qRpXKYwpUcDlfqILsCRABMxYrMQMmtKJMd+eoik
         w0MTLsjeensf4esa2/w3Fjw0U7gRS0EUUh9iBzgU5o1MmTRX/8QiCdrlZkwM7MiKFAud
         AiZN/ZSLT7JDW4R9gJ/Cj/Bszp51IRhV3PORwMiH9ig4WUOwWqzA+mPvT4rUPKqnpSct
         fU7taV3xikq4+pmV+lNHz36m65Pq3DktI1Lu4IWN0BG3uNcqRJZx5pleJ+KEj99/UHE/
         oOfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395127; x=1797999927;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :reply-to:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pOtp8rhWMMOrDVB6UmSnwFjt+86qHS42cPlIIdbNk0M=;
        b=V2qFPSRsKOdd7VWth+TOhETDNb0LMf/YoLbFvIu818taSEYB0ryI9M60l4kb1+VLfu
         eTP74JJwXzGewqVZE0FOWFzyt4RYgERHYLFDa0w4oQtvvNF8rycFWWTL96VWJ07msqHi
         MZ2KZVO1f/FywXKip0NO6KMny11L5snMAq1qyT0hOqk2Ms8FDrhspMuPnoNlpYvtahyl
         ubl4aIejleSk+5LyQN1B3GTx+ih7F7ULbctuJd7O3+F1hEcGNKqi9B98DrwWvjNd+xbo
         VNUSHpsgCdNqW9IY4kADKRZhkjRsJoW9Lm2sIj+txm114lI76hosqVZdNvMtm/Gy5W2v
         SgiQ==
X-Gm-Message-State: AB4q+uGygU8gUqwKWy8yLQF5LQTd4m4mOjvPs0O/+CoHcj+ugyjBO3lb
	KYIFvbW4hsyYdaMvdhr43tl6MIlliji6Fu2jOi/j0kE4bRT2Jgfbyn2RmN1oCZAs1xhgPH5zGKA
	3FOG5IQ==
X-Received: from pjst23.prod.google.com ([2002:a17:90b:197:b0:3b5:35ae:2317])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:54ce:b0:3b9:4cab:8d4f
 with SMTP id 98e67ed59e1d1-3b94cab8e38mr660431a91.3.1797395127063; Tue, 15
 Dec 2026 20:25:27 -0800 (PST)
Reply-To: Sean Christopherson <seanjc@google.com>
Date: Tue, 15 Dec 2026 20:25:18 -0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216042525.65520-1-seanjc@google.com>
Subject: [GIT PULL] KVM: x86: Pull requests for 7.5
From: Sean Christopherson <seanjc@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Sean Christopherson <seanjc@google.com>
Content-Type: text/plain; charset="UTF-8"

Sorry for not getting this to you last week.  For about three or four days in a
row I was *sure* that would be the day the vulnerability bleeding would stop.
(cue ominous narrator voiceover).

Nothing too notable this cycle, just lots and lots of fixes.  There are a few
conflicts, but nothing major.  Details in each pull request.

Thanks!
