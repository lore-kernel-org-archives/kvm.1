Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796084214;
	b=mc/sK41xJ8RHiXz9/7bC3DIPWE1HHWWHqt7OICiicnCdsVKbpFv/SW0/GJN02eTLJJIf
	 aWoWhg3MT/SOZldtkogHTzYnLencsFFfyATeKN7zzcrR1FEZG1QEwsDY1R29szItslM6l
	 vL6g0yycQbY6lNFXhLVjridLrwI/adtBxoTh+L5cDOmvUnJJHbRgmSRFpB2DA+jMQ01M+
	 iEZVHBl7UNCd0qhXRchh6UD06iYIWhS/oP2OvKBwXNUYKExfgGChNb/Gksi/UWqprxjkp
	 UgvvLkofIo/CbFBj+X/Pq48AQjCFP7Oqi47FvQt5KkidYoXz6Ts3wlA0iKZWOP2h1Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796084214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=y1l+NmmhA95HJM7wTiyC4E1skCgkqpTRzPQduzA0goc=;
	b=lM45c6HwslgJlKGOMa3ztqdGqgtWreUJrNB+LXsAbd2ojMc8bdmmyu3273aFV7YugydK
	 rwiKGuCRqB/Qs0KCdff7a+w990bIfzn34dUxsNAMR8BzBxcUnfvjdZHw+kLRqTGlqIWfL
	 9O+rK61T7CW4qTFXLvHtrlv1SY4qwvdizvqFAyqBzmBNJma55i+Kgx6StjUidC339xxJH
	 xpLVbpK4AzDBpSBvjGuLi3xZShk6ut6BvUn60mSNjJPnOfS1IrVxVNiOJmqZE4mbRspbC
	 g0wAL5zX0gKBCpr8C9UC5GIRWFIdNkJEwewn7oyHXZHhWgibSp5dmyzFcVChlV6RhWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kwl26BjU;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2629B606A31A
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 00:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2629B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kwl26BjU
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57ce46ad0c1so11419242b6e.2
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 16:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796084213; x=1796689013; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1l+NmmhA95HJM7wTiyC4E1skCgkqpTRzPQduzA0goc=;
        b=kwl26BjUqzm2qEZWToCplWQqsvhIz3XPXatofzxkS3+LvMw8r4w7LEhSGx77QmpZBb
         sSqLBXeHJqEFVIvhy0kyMM9z/3u5OhSViimPcobtBItzwdlW4aC2who1pAlpZF/Wqt9V
         LjUrJiu/ZMmoScASUg5f9v31UIU2xypsiYWwfBAQuen9A8wRFTKpV67cpYmcow0izulA
         vzp07Ht6furJBrwumGLdA/uTYfcqOkv0eCvG8VNCCAVSFDMEC7SxKpgvuMj32+N9t0LD
         ABL8plcrLi6/15EjgLSXdBa13zseTWQXDKI4whM7hAep3q4HiQ7tC19ona0A6/wH5Fqw
         4tlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796084213; x=1796689013;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1l+NmmhA95HJM7wTiyC4E1skCgkqpTRzPQduzA0goc=;
        b=agLVpm8c0HHm5UYK0Rb2lvM1ii6BGhCY25YxqKHbzzXsMWOrbFIpI+l4uePFe50xSU
         73KlKA/9kIEC+87kWSS3tSSaP906OiEuSRvISlVL4d+7VmU2VbkmuGGdl0ZGkXx0MdMd
         JZovFXLnIloL478+TjeSc2N2b51IO1UKyio+39N7tfHwpfKFMDyFri7YI9fLRvMlTnZf
         rJ/mHJeNhxS4J8ZBdXmR4yRU+RAj3fgbelCCwjH+jlD4B2v4CAlkMfNHgP/AeFElcbnT
         qvpte6L62JFGNcHOqTYAEtVctq2b19sjQOJFk4Wkufp5JnxJgunup+I0HDaE9awU63OM
         uqoQ==
X-Forwarded-Encrypted: i=1; AL+hErFQFVEoW+VsV1x5f0WB2Dvr5pYw1atOLOrc1D8nLNzq4Y+qtHcwuIUotDMYtAwqgZEDIbs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DHTsV8LeGk9sGAaoxp9bicXMlwi6hSGcIoJPpXqCqFKvxmJk7
	+201TR282005wcijNg9LI9zbLzr189BXoYmPVJBeFoMYD8OVIs6eQQX31XcIW6P4UY7y69JFnKX
	iudimLCEeFFi/Y7U7Jp2uiHrjsw==
X-Received: from iocow4-n2.prod.google.com ([2002:a05:6602:c5c4:20b0:9c4:bd6e:a838])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:151f:b0:576:b73b:f273 with SMTP id 5614622812f47-57a0a404fcfmr36448512b6e.21.1796084212742;
 Mon, 30 Nov 2026 16:16:52 -0800 (PST)
Date: Tue,  1 Dec 2026 00:16:01 +0000
In-Reply-To: <6a874faa-04d0-4c8f-aa23-2a80fa1fa379@linaro.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com> <6a874faa-04d0-4c8f-aa23-2a80fa1fa379@linaro.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201001651.930488-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 00/33] ARM64 PMU Partitioning
From: Colton Lewis <coltonlewis@google.com>
To: James Clark <james.clark@linaro.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Russell King <linux@armlinux.org.uk>, 
	Jonathan Corbet <corbet@lwn.net>, Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

James Clark <james.clark@linaro.org> writes:

> Tested-by: James Clark <james.clark@linaro.org>
>
> Re-tested some of the old bugs and ran the Perf tests on a partitioned
> guest on Orion O6 and N1SDP boards. Also tested some basic Perf commands
> in a nested guest using your QEMU patches on the FVP.
>
> Had a quick scan through the patches and LGTM. I'm impressed you managed
> to get the sashiko comments down to just one for such a big patchset.

Thanks for the testing and the compliment James!
