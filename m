Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796169004;
	b=dcTBHKlEAW4P+BT/suVFpAZ50N9m4oGirqPKgcCng18cteG8S6pOidWsu/oRYvHOrFPb
	 5wZjRKtlK2KptGv+A5+o7ry13M6sd4C4Ao9fmverNJ3MOvZ99Z7vKP7oiTIBeKk2RZFhv
	 z3DQNGXT48h4h3I+ejT6zXeSplRBGzYszaX89z1E1rRG7ynIQNbdgBOyU+s/zSDQh/Umu
	 UJDFwyCW5KMedlsu1RCzApap6oF8eqIb8jbtR8sqBZBvPq4vUwig9e7F5T1r7UTGGkZ9Z
	 +6RD2V8HkPM5YGsQTNk4v47B1G5uP6ymHa/pRzVV0jXcaHSXOHzuyZLpxjz6zab5yyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KbKWVhOCYdQVFGilIVUoJSbC0eQxgpcCLy3NFmjCWWo=;
	b=fROh22XlfksKvzQuoyi857qzc9roCTLuuHgpesfA3MgJ47qMUcvCgs4rkZZ9/ho8EK7L
	 KHOOW0r069DHF+HrdCtsyn2Eus4NrRrDE5SXs43X+KtOxR78OYuT6bDy+G12dxpdIe0zj
	 ct8kywfFIxnedaZ0iP0VYiuJ3HGOscjpm28JdEJE9MxaxRdi3YcBsGvxahu894U46XX/R
	 maCsnUPrfZ5fXO/K0WBC8ztV7XGi+YBv+R5RhIy8XV0r85GtIAtWPO0iJlQNVc8vcokqR
	 +GUqeC7wnvcbrbBU3WEfm/DZjlJgXcws3XPaA+AtQnMeX6WVGFprjevbCkMgxER+T7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D80R2O8E;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB3B606A6A7
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 23:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB3B606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D80R2O8E
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f053f9631cso159492735ad.1
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 15:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796169003; x=1796773803; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KbKWVhOCYdQVFGilIVUoJSbC0eQxgpcCLy3NFmjCWWo=;
        b=D80R2O8Em/+CiAc0p9r4Mf0hNfzcK8JIK2dHWelFJ3wpeMrqdO3iUH1ooXV1i7/6zP
         ZdPihZn9fqvszg61FlKJcAJ1TTSqwegprUR/MNpWhWITD5jt86NRP2nmWiO78rKEr9XZ
         DAOrLSkQyaaDn2pvKtoacdslKLTDEgvSlIZM5dBYaCS9exya8ljTq8YfZo00EmTgXR9D
         rlvW/Q46H+uTOlxfkfV8+0J7hnhYs/V7nQb/r4p7n+N3WlHRtK24dzX9z89WR/h2vmUH
         mAxw2KwxCCg7Wk0KimdXjIevL8EiPBZfN2Zhz46c/BoP4Dzsf+gjGknGs1tQshBCceri
         UtwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796169003; x=1796773803;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KbKWVhOCYdQVFGilIVUoJSbC0eQxgpcCLy3NFmjCWWo=;
        b=z511y/qUPI0HE4vP57TWD+mr5aHVY0tevvWvtdqJ2dCOrwZEpc+7wr7lgS4j8ek/f4
         br48dZLFHrwtmN7VXT7uKUtDdoCcC0sI7pByW2h8Mt5MaqNLoReNW2cwYRCLgG85/iSK
         EtY7UZbEocydZNpISquILePyDWIwGAxlhI+x0rDaVL852lxHsvwPCuntFmEESUidJZF5
         sG8mDHQHAwIWleePMFPZeUDLyDfa4/TE9I9wrImfBSWCEzsmF9cq9dk8GYtc06tF81fY
         kjhzHT5TrwfEugota5A0IRdzMP9ob9WSeWTmxOcxOEJfbheNxv5x4lkT1YcNvtJiaxjI
         8XDg==
X-Forwarded-Encrypted: i=1; AL+hErER0uAtJQvigasL5NBSsgyMXusyO+x+T0afC1EjhhkI+bzoWQgdaZmMohmxPUSQB4Ndlnw=@vger.kernel.org
X-Gm-Message-State: APuU4Z90VJe3EqtP3mIwpS5IDLUcYTbIjtyRkc0h5SZ6WSc1Gw2Llw9u
	OZeqVyX6kqsKHryObPO+IqQWoJtKfodxuOZotR+NVTdajNyzBBLqj45iHGcH+C/DXDTP9iQxC6S
	f8wfojw==
X-Received: from plbaz1.prod.google.com ([2002:a17:902:a581:b0:2ef:d0d7:afa3])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:ea01:b0:2e5:98d7:8202
 with SMTP id d9443c01a7336-2f03f1cf4f1mr411083955ad.13.1796169002632; Tue, 01
 Dec 2026 15:50:02 -0800 (PST)
Date: Tue, 1 Dec 2026 15:50:01 -0800
In-Reply-To: <20261201171413.2289887-3-yosry@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201171413.2289887-1-yosry@kernel.org> <20261201171413.2289887-3-yosry@kernel.org>
Message-ID: <aw9dKX9zu91u2VQ3@seanjc-mac.roam.internal>
Subject: Re: [PATCH 2/2] KVM: x86/pmu: Clear PERF_GLOBAL_CTRL after switching
 to guest LVTPC
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Paolo Bonzini <pbonzini@redhat.com>, x86@kernel.org, 
	Dapeng Mi <dapeng1.mi@linux.intel.com>, Mingwei Zhang <mizhang@google.com>, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Tue, Dec 01, 2026, Yosry Ahmed wrote:
> When loading the guest PMU context, clear PERF_GLOBAL_CTRL after
> switching to guest LVTPC. Otherwise, the host perf NMI handler may set
> bits in PERF_GLOBAL_CTRL after KVM clears it (specifically on Intel,
> through __intel_pmu_enable_all()). 

But disabling PERF_GLOBAL_CTRL should prevent taking any perf NMIs, no?
