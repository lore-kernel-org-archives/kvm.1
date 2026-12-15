Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375299;
	b=OXG9ZsTwNZpYDm4xrQ3amKIzYx6V1TPJt3XOi8R9WboLj24Wl1nOlikXXMHIdzudQu7s
	 J1CG/OKvIzZwc6Ri+UHQFlmsbbWA1QFr15f0SZet4Q8YL63/onJ8bHWg2ObntB6COwy4V
	 fE40FFSOQAmMYI1fo29E9G9NCb5cSWsSk+qtnGGKJl/gfji77Oc/Pi/3RuwzfyVH5WCyP
	 3mzM67ct4++RyM5olYMoklWm7d2L+WAplbAut7mDeF8sR16nz/gfaAxZf01TtSQr+agHL
	 bcYxruJhjsCORy0N6oyR2xH7mnPgOBv1p0o1ustC48m42DU7RIp6UTe5DugsEr8y19w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=8pZrpIaCBixwXTKT4oK5MVXbRtCR/Y/B4dQzhoZRK3I=;
	b=VFaCXaSxUHO+CVsXXOvXzy0Ast78yAg9ZcPHX4IqwB0ELhQah5fH7CLoGMaDYpw505OM
	 0nyh9lRGTMFJB5gW+vW7/eHlYP+eL0BesIw5kRcFtPSzKWz9RL6lnqctYE5YYWix9nFFo
	 h6TLgo/eO5UBYLDwe38QsnZVWm385eq9QBEtxZP2MhmqBYezz9AmtM+NDwzSNe/xBOBK2
	 t012GGrzmNlA+Pc331zmNS+o9mfO9MuJwcU1OJVPDv0L862gUk9ijpQcFLUNWIpJvs2oF
	 pUv3CUEQ8kQmCfg/TwXv6uHmCai3dFJb3fMajr/6Tmwa1NoBZR8HdG/YrgUvO4lwLTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FUMSPy7G;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B736E606A31D
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 22:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B736E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FUMSPy7G
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so1204988a91.3
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 14:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797375298; x=1797980098; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8pZrpIaCBixwXTKT4oK5MVXbRtCR/Y/B4dQzhoZRK3I=;
        b=FUMSPy7GTEnwH7rVdOiazqwk+0geDJiEsWBF3zrHSqWpHtzHLqv4rd6GqbdQHd3GEy
         uOpqSbVOl1QxjLjvzjzxf7WtVqCdXypvYPlTy94VNBGYQ2VBw70CkDpylF1oPN1d5GEW
         Mvs+Eg5TVA/cv41ha0TReGut0vU1XEExMxTQyybKUiFpc7GluNWuacPC8mGZo40AAoPG
         ByiLoiq3wcyenLnguE9sh8H9sh8uImD1YxfxuJ8cGG2OmcnhoPXzQXgoL5wW1qFG6x4s
         zJk3/fDNjJiWzf+VH6Lx1ANBJaJPtevtvIRm1RIt88E5Tz3huMMQImCIRKc9RKGr22iT
         BjMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375298; x=1797980098;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8pZrpIaCBixwXTKT4oK5MVXbRtCR/Y/B4dQzhoZRK3I=;
        b=A/yDyThKAJlDfaLgmXFljPwgKCQdhyQKk7u/2GBZMGEm5e3hcOZactR3Zsn9VhXJP9
         eQvzvH/Ov39TT8Ez5d39XmrjFk/bk1e/5AKCggB5V5O2Mbr63sXsjg54rnfWrJL7WBHo
         nJUYkOtrMu8cRj58P/d/go89Yvcg8UsJeXx/SpZRleIcruurc8CKV7Nby11Xuppdoegc
         LnrDwvnBiX0Q9umDfqU5v44VqZKaaKWUin9hXteQIxbNIQqSqcTfcp8WRoaGH4YEJoaT
         WCRu0sMXRDgPZCuJkou4tza9F3Ofii9VfU71xImbY2SkTkhih/89ZmFEM9SunLh9FRi6
         MBkg==
X-Forwarded-Encrypted: i=1; AL+hErE7/Wlu9C1ya4TP2mKkaYoZje2GH9zTlbk80FY/BRd30VUNI9jVX7V4THPOboE7WUpO0Xw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1aCOhDFq7SWiq/Mr3QZ9AOor9pFj8NSpwsfnxxlYIqAGYYJjZ
	+NrvV1xe0L6LpDKC4TDkjpsQQyO5gLRpJMXPEA52GAYTtjCNJNBGyt6HzErWAX23haUqK4f9yHs
	D2nUQXA==
X-Received: from pjje6.prod.google.com ([2002:a17:90a:6306:b0:3b4:119b:5835])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3d8f:b0:3b1:bee2:223d
 with SMTP id 98e67ed59e1d1-3b9461b920fmr718452a91.53.1797375297774; Tue, 15
 Dec 2026 14:54:57 -0800 (PST)
Date: Tue, 15 Dec 2026 14:54:53 -0800
In-Reply-To: <20261207115051.152083-1-borntraeger@linux.ibm.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207115051.152083-1-borntraeger@linux.ibm.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <179737525000.22753.6712548049480607864.b4-ty@b4>
Subject: Re: [PATCH 0/2] fix new ioeventfd testcase for s390
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, KVM <kvm@vger.kernel.org>, 
	Janosch Frank <frankja@linux.ibm.com>, Claudio Imbrenda <imbrenda@linux.ibm.com>, 
	linux-s390@vger.kernel.org, Thanos Makatos <thanos.makatos@nutanix.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, Halil Pasic <pasic@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"

On Mon, 07 Dec 2026 12:50:47 +0100, Christian Borntraeger wrote:
> Sean,
> 
> this was a new failure in CI for linux-next and here is a fix and an LLM
> created s390 variant.
> 
> The alternative would be to skip this test on s390 and write a
> separate testcase for s390.
> 
> [...]

For the record, applied to kvm-x86 generic (sometime last week).  Thanks!

[1/2] KVM: selftests: Use UCALL_EXIT_REASON in ioeventfd_posted_write_test
      https://github.com/kvm-x86/linux/commit/0038a05f9578
[2/2] KVM: selftests: Test ioeventfd posted writes with virtio-ccw notify on s390
      https://github.com/kvm-x86/linux/commit/5a6d05a6b8f3

--
https://github.com/kvm-x86/linux/tree/next
