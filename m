Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374011;
	b=Conrdoq/nat1VQoSIs3kU4FaMbBpLtavH28tf5z5M2HOblG+ZwEr5JoIt0OBIr7ZmVZK
	 Njb4FZbZ2tWAyhuIUz0rEoNRdfsT8uSH9N88sSvu7zzw2GEEddF/YKz9F5ICK4Qk3Irul
	 72Gein6peuOnjGUgBNvReNRiG4HztQae/C0W+74LAKJhsl5ruakMWTT5dkUWO95yCNPPr
	 HSrKEMLBc18hOGOXOaDzUmHentW0Ug8Mz1QmI2nu9J3B5QLPn8MXy0zVgobglGIK4n1lV
	 4UlgYzMYHSO1jH8opRQVbzb0b4fGsY5k+rdBaK65pQZfrWo6xlekgwpiViOeMCy0WiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+GNrZmYEMO9Qn7Qfoq57UrQonitLkBxqCEg5QJWotGM=;
	b=ZqGja6zwS34JkmaZ+QfRdkxoszfU3NCjhohfhw8HDLIcbNsQII5WCnEp8wEzsy2QDQeH
	 1CMyn4m4srMKZGt76AzM+zvOnvv9smtqd2C/KT0pLIeFGCdjJZBtMpNFHBd21PzlLRZbf
	 6Q7N3N98AqZG3/iGi+J0GCE6VVBizJq/I95wD+0sV6hAuVfggp1yHiGFZtZiJafy8clwB
	 TnokBJsuopo94Rg1Haz+PLrBIJmMzURgj5gTQbB9qfp/b+FKa2Q4vCo1QQT8+qnngPlbj
	 bv0aeAz3Z+agswF+T8s21uHiVe+txXdD+g/WPujJJT9Af/V9a9gEFHfzpDRSR7wJGFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M7cpEKP8;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 185ED606A326
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 22:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 185ED606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M7cpEKP8
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8651b60905fso1564966a34.3
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 14:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374010; x=1797978810; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+GNrZmYEMO9Qn7Qfoq57UrQonitLkBxqCEg5QJWotGM=;
        b=M7cpEKP85Ip+oHvA8OlsIT/yFFKrhyOwOCQULMq9OzrT0cSuCEe3iFhajpntXd1V19
         ObmSgw4jv66DQn1gLjt+0KiWWCu+oIAqR5mxmFXVynmUrAJbPbGxeSB+Eq0I9LBegmEI
         RxRyd2ynWfB18HSw6nmDc8L4LG8C3fkBBlhu5IB7nH+s9RuzlHbEYekmDq5FSyQVnl7j
         jKLGiZcC/N548lWR+BzrA7kScl4C4wtrp7T1YzbxONDtNn7+8zjO2b2fXy8PBiHHLH5o
         efGgcy9sedKFK9J6s9sQS4IeU0Pp1x/PgDktsyDDRWSyhAHJ3iBToy436CEW+GofMzUK
         PvMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374010; x=1797978810;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GNrZmYEMO9Qn7Qfoq57UrQonitLkBxqCEg5QJWotGM=;
        b=WOGaOvBI5lL0ex+dju+q/nxWXRjQjXo+QGtRZ0J+XJZK5zN9YOewos/AshaX4u8qkw
         Fd6K2uc1YLXoHXhsvqOPPxETSFDvg57bV4c4pLt/qlHWxGmEep5tDw9OxYky/ZDiIEr7
         mIdqNs5Ww4H6QBAKFHqBCcthRGcJ4GEkhn7h54Cvb1lA+k2C4Rm1LJMox38DS3Ff9n2d
         ZHGjxcbgwemRCjjXTZA0fPSzvXWWwFuE2q7GRyp3HknF2tPum/22a07COeprRB0BoaVG
         MyrPJUhZV+H6uNPkv++raZqDhTwIIc9WS3Rvx+931o6FFnH9i3DEiX3jtG5nr3rlgObr
         ndmw==
X-Forwarded-Encrypted: i=1; AL+hErHfjpIPlM5AOiEeDbsHLW6tFiI9q2Aec/MzLbXCfupNDHRMxB9p+A/rP2opSLCQRyzGFkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAlZ/tooetF1k4Ao2OyRpD57xW9DJFLGByVEGY8dFkqhsC+Wqj
	SGLFFrlA9i13cGH5fgE/Rr1nLaMn4Osbcqznw4vcUUk9rOI28M4ZylCjAhx0LrXbywWWguiu2Uh
	GHlMf2hrw9F3s62XqNkGi7Wssdg==
X-Received: from iloo16-n2.prod.google.com ([2002:a05:6e02:6110:20b0:550:139c:f3a2])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:55d8:10b0:709:f34e:e466 with SMTP id 006d021491bc7-71f6e9ce4admr449846eaf.88.1797374009723;
 Tue, 15 Dec 2026 14:33:29 -0800 (PST)
Date: Tue, 15 Dec 2026 22:33:29 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215223329.2819879-1-coltonlewis@google.com>
Subject: Re: [PATCH v11 00/31] ARM64 PMU Partitioning
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Russell King <linux@armlinux.org.uk>, 
	Jonathan Corbet <corbet@lwn.net>, Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

I see Sashiko got a pickiness upgrade. I went through its v11 findings
and found several real fixes for v12, including FEAT_PMUv3_ICNTR
isolation, downgraded guest PMUVer trapping, ACPI hotplug cpumask
handling, perf ctx_time_freeze, dynamic HDFGWTR trapping for untrapped
PMINTEN/PMCR_EL0 with pending overflows, and hot-path overhead
reductions. The FGT indirect-access and HPMD warnings are false
positives, and the emulated PMU HCCD reload item is pre-existing.

I will queue these fixes for v12.

-- Colton
