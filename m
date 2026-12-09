Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860448;
	b=cszz4J6LltEsvwqZNXyIPgpT/b4hYu0JaSbHb6onACBcjDeid09vPsavuymseDvQgck+
	 KUpmkLfX6hxdy7R8FmY4vU60tOjtnZ1z4qOzrf+eg+x/u7MfEUSjnKjfbZLLfv7UAwuFD
	 ICWARb5CdhoTnU1yt3JHTUb56/kgCsoM+TE4uCWEFGkJmnWGKnQFdVMmJ04A4R2EbJ0YS
	 VORT/GvcUOpUE+lKzVWPubzsM459Sor9duJvbf953SRxLBwJYNBLO9y2xITeHgrQHtqM7
	 w49L1YK0M3w/PFmYDob4cI2AnIRSwRPr8Fk5JbRPmPmcDVbKmePB0ONssNAfFh/YAiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dg3YIZfQntxVgGuQXsuZLHqfHgqY6y9PQD+uT3NAUlc=;
	b=xMm0svOKjeZzYWWoXMyFAOtPNQgmHx3cfmh5qOCAViMYbNVmpokrhnNH7Nb9uA09mkLJ
	 FSDQBIXEtTzxU+8xgOuNtdEtJHI2elB95kWOeip/ItRiZme2bIFyoGQ3iKBF89CoF+JwA
	 ocja8/4lHh0FWp+O/GAeOuW24OBWleAh6dsovjknb/T5NsvtxFX/J+AIZhDH8LvkBXy0e
	 wuc4XevT+nzFoTsA+1sWjcTjoAhu9GwD+lc8XYLfEzBglW7CjOG3COqOnV9Z2ELrsKUE4
	 RUL1Aq1ZanXDKaxQdGQTT2um+OOiyPLXhSdayo5uw0yneMyundGIDi2ns0nLgUNW+5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="QreL/NRm";
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB54F606A323
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 23:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB54F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QreL/NRm
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4a7de733fa9so1508019b6e.3
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 15:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796860447; x=1797465247; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dg3YIZfQntxVgGuQXsuZLHqfHgqY6y9PQD+uT3NAUlc=;
        b=QreL/NRmWMAhZAce1L64eAhIuKMLziCS4gYYLXQAXwLGDmoMl7379VXreDa9dxpBzH
         IN/k9mINAwwqaGchXckmIyRuw6eulFnjWQVWjpFD5sVvQZ78x1sfoNGjIXqOGynVwCku
         nSuGNk4JsPE+nAqyM3AIRC9Q/WgqzPxWenhxBO8WNayUAtj5RG6VOCTc7GJhWBfbd4bK
         Fku0GMjfrNF9N9te1SG5aEFeOgbxcIcp3n1OD4lvem2ismG/4IdIOxU7w8uRuVJ4hSf+
         4F2HWIOgWj9PBvOaHGdFW/C3YMeHLDn/PJwNnHbmlrC8XZyTXdtgzoEFia1RgLL+jQeS
         DLeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796860447; x=1797465247;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dg3YIZfQntxVgGuQXsuZLHqfHgqY6y9PQD+uT3NAUlc=;
        b=N3h/erUv/5p6txc4CWocoPdtd4QlrOuNujBvRmQKmdd57ZlCKRDhnm83bLs8wELL4E
         jNd7GNAporgtsiMnjYCZlzJzmpVXDPgSaxco9CuashN00tTSbCE5JnSN5fby+GtWQA04
         10ZLSnVFvaISJ9EmMZdNWxPkregMqp5+qPRu80GKdTy4zf/kq2d9sH8HWtqBmm5mFa0C
         kYkf36PLGgY9cFR7AIYQD57YBJX18DfHhudkhxNKTCDvh5YGccVufjgAUxAIlmbDKqTm
         jEvQmXHRAUzsfLmrDG5s9SbYJ2F/ZTm8psEPDUdX5so6/dWhGcTPD3anm1kjCipXKjp8
         Tb1A==
X-Forwarded-Encrypted: i=1; AL+hErF/gHrRmqjukZH8RXc3NOoDe87MoZjZTNOBUaUSb0+Sx+kv1nzGSI2xVz+8QxnKGvtnJ20=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gjPpy7VxHGvKpl50/5jfL6KVOkp1nQ5nLjDToZq5US/s/kYxJ
	LRfYYYBn5WHdNS+ZSDLP+rba3nGGV5AbI1beTMH4RX/N3MiNQ+eTCpNG2da2PuvgWvVkYQ+OB4z
	wH+7Rdg3xjsqkkD4Fo+z1gJOspQ==
X-Received: from jatu9.prod.google.com ([2002:a05:6638:25c9:b0:624:43ed:bcfc])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1a02:b0:4d6:93c3:3e8e with SMTP id 5614622812f47-57f93f94ca7mr3765718b6e.65.1796860446454;
 Wed, 09 Dec 2026 15:54:06 -0800 (PST)
Date: Wed,  9 Dec 2026 23:54:05 +0000
In-Reply-To: <sashiko-outbox-257661@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208230353.1005512-1-coltonlewis@google.com>
 <20261208230353.1005512-2-coltonlewis@google.com> <sashiko-outbox-257661@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209235405.2235751-1-coltonlewis@google.com>
Subject: Re: [PATCH v4 1/2] KVM: arm64: nv: Remove unmapped guest stage-2
 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: Colton Lewis <coltonlewis@google.com>, Wei-Lin Chang <weilin.chang@arm.com>, kvmarm@lists.linux.dev, 
	kvm@vger.kernel.org, Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 11:27:31PM +0000, sashiko-bot@kernel.org wrote:
> - [Critical] KVM: arm64: guest_s2_mapping_unmapped() drops entry despite
>   skipped TLBI

Commit 8980b5ce5824 ("KVM: arm64: nv: Upgrade sub-page TTL hint to
maximum size") on kvmarm/fixes already ensures compute_tlb_inval_range()
never returns a size smaller than PAGE_SIZE. I will rebase v5 onto
kvmarm/fixes so this prerequisite is explicit.

> - [Low] KVM: arm64: question on sub-block deferred TLBI before tracking
>   removal

Per ARM DDI 0487 R_TVTYQ, a TTL=0 stage-2 TLBI covering any sub-range
of a cleared block mapping must invalidate all TLB entries derived from
that block, so no entries outside [addr, addr + size) can survive once
size >= PAGE_SIZE.
