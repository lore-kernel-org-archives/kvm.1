Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172948;
	b=ur2st4hgG1UIUcGVCZvEMAekQThjXLtl/Uy4so1OXUssItrxFIeW4XcQWGw3zWsxZGPy
	 UxRBaDpAchVk+I9K3kyP/SDmMiNA8x+8aurN28CoK44PkXgC7p9c3mV2MQDMPW/OIxAcd
	 sCvsCcbahXo0K/KcF5jsjHJTLLuVrrJZvJl4dbK4Z7zAkdsNt0ZTPrAQG1kZrJVj0yJ+N
	 RDBv45dFjKS/JNIUWo+upRhz7pgOM1DTAwf2XknJCb0p+axTjum00OMSRaHnTKuMEsuzv
	 jCdgPL7Kcl/GXfcPpSQBT+5f8HLdUZFxab5LoHgjYrBiRO53dslNDCBetdMRRoIl7sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OAmd07G+kn76Kw0jFkDFyZCDFfQTfJOa+Nq2kdy3m7M=;
	b=1l65pTbCDtPM0BwIcGLWzWjt5TxKH8B30hGfVspA7TeXmEP46MzjegaBDQEpwyOsIaua
	 JcRK+SEv2QKHyfYLt0EPYBComjqQQZsHoM8M+FX6dJMCGFMwDftXk7I1wXVrVS6PF4s0X
	 9VDJFhaMSTG7zk570l1Qijp8vW1DDwwYdjzv3FuW3ae4WWHv3uyxA4Wf2MDAYsKpEjvMP
	 +0U5PdJXRNK876MXM6sGt+zeKK9//DiUhgwODA0SYG3WtpvkEjOjc3J0qWz4MWznBpgeW
	 ZWpy0daJgCHS6Qc/S3MLXHvwThugFXyxJTV94zjVtX9ogUI5t8cgF6Jy0Mou+BJJuqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ajJRWypi;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F60E606A31A
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 00:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F60E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ajJRWypi
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b6463f95a4so9811633b3a.2
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 16:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172948; x=1796777748; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OAmd07G+kn76Kw0jFkDFyZCDFfQTfJOa+Nq2kdy3m7M=;
        b=ajJRWypidgDV9bGSfuTARBsHIHyZIFyV/tpLBXTOd/C/yD4B3+X67saXlsksmUfBpW
         bDAXDKlDLbpUmy48oTbPgaaS8Ii+Znz/Yne3SbTiPOEkWDyhBhCi9140ifmiKUP1T7D6
         7SyA8pIhQVOi60HlSzBLkyvOUeo7ILSiEeky8XEZGlnI+y6BRVNRyH6yCMPdS+nB6lls
         WwK+McCBQIJSL+iMoQMDNY2ldeeKiFYoVWQySWC6oFBuVFqpQKx8S/M7wf0Za0nKhzc2
         ntNlFsy4ro+zKP++MPjyDiWugHbt7NKL89+NLfK/yK5RQbesbBfrdTvf7trUD8ZtR9fE
         Banw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172948; x=1796777748;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OAmd07G+kn76Kw0jFkDFyZCDFfQTfJOa+Nq2kdy3m7M=;
        b=jSEttJcFUSgonyzYOd1cGIoCF7RivvLjwGPoiqr2qNxOiPDneYNlYXyYGKctw61U/n
         sAVZh/1WFxgJJ6gNFGUF+06EXssqrKVR6ZGX+GjtycoI4iVm6xlRjJUUz1ZeGn6WOQU1
         SOhXM/8a1D7vPOWYhyV4T06Bg2lRXmiMq+HRT2egCCIYnO0dRwBxnX6+kHB9uCOdHLL7
         DNMAC5wXDcsapKFQtVFp/cbLpWsCs+eIRzSCpv8M/dSZxzuH9h+hDT2BoeXGhvOqLSFZ
         F3UI1gIhiFHrRkPwcFy15mopHldhohCPozYF0EQDYyrXzQEJS7Le+l5w2LAMVhwsdq+j
         4BKg==
X-Forwarded-Encrypted: i=1; AL+hErHdflbWun1wVHJDTvvm4Fl8hCZDiZlJxiBVLR81ZeBST0tuJE/6mlZR1BusKo/ua1cjRD0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9F+Du16/aLobHHrWLVJNX3vj7LYekJz7X4Ol7x2oabJkys2+Wr
	Q00j328nxJf+1yVZQQ7YYpzf+BYr1ipasLBC5WwU4hePQdD+/KfOVOJkZ47Yy9c2HwEQcsqciqv
	CBY78tw==
X-Received: from pfbks11.prod.google.com ([2002:a05:6a00:4b8b:b0:8b5:fe4e:af1c])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:3902:b0:8a0:3685:23a5
 with SMTP id d2e1a72fcca58-8c87d51b345mr39782624b3a.53.1796172947468; Tue, 01
 Dec 2026 16:55:47 -0800 (PST)
Date: Tue, 1 Dec 2026 16:55:46 -0800
In-Reply-To: <DN4K1F1Z8M9L.25VB33PVA6VDO@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261114132200.113697-1-aaronlewis@google.com>
 <20261114132200.113697-6-aaronlewis@google.com> <DN4K1F1Z8M9L.25VB33PVA6VDO@google.com>
Message-ID: <aw9skqwkE_o8Z-Vc@seanjc-mac.roam.internal>
Subject: Re: [PATCH v4 5/5] vfio: selftests: Allow a size for vfio_dma_mapping_perf_test
From: Sean Christopherson <seanjc@google.com>
To: David Matlack <dmatlack@google.com>
Cc: Aaron Lewis <aaronlewis@google.com>, kvm@vger.kernel.org, alex@shazbot.org, 
	jgg@nvidia.com, Kees Cook <kees@kernel.org>, Andy Lutomirski <luto@amacapital.net>, 
	Will Drewry <wad@chromium.org>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Wed, Nov 25, 2026, David Matlack wrote:
> On Sat Nov 14, 2026 at 5:22 AM PST, Aaron Lewis wrote:
> > +/*
> > + * Parses "[0-9]+[kmgt]?".
> > + */
> > +static u64 parse_size(const char *size)
> 
> +Sean
> 
> This is a copy of parse_size() from KVM selftests
> (tools/testing/selftests/kvm/lib/test_util.c), which points to a broader
> problem: VFIO and KVM selftests keep growing duplicate copies of the
> same basic helpers. Besides parse_size(), this series adds
> timer_get()/timer_elapsed_ns(), which overlap with KVM's
> timespec_elapsed()/timespec_to_ns(), and VFIO selftests have their own
> VFIO_ASSERT*() macros that serve the same purpose as KVM's
> TEST_ASSERT().

I would say extract the common bits without {VFIO,TEST}_ASSERT(), and punt on
trying to converge the ASSERTS, at least for now.  People, myself included, are
very opinionated about the exact output for error messages, and there will
inevitably be cases where KVM asserts and provide more information than VFIO,
and vice versa.

If we want to make the guts of parse_size() common, it would be easy enough to
provide __parse_size() or whatever, and have it return success/failure so that
the caller an act accordingly.
