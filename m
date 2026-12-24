Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089047;
	b=5N097MXikIHkqyvzlB7g9yFW9oWQjUH1ZdvkEbDWmRKKOsRefwEOAqlQ7J73kyP+CMWC
	 lyflC3GCuW3rk03cZ4xFGIA8BmrpdOmkRnHj3iEhc4Acuagz74SAuVKD4jZ7CmJPdwBfq
	 pSKnvOumMpZRxatLCdTZGJimMMZ/tCPxQG36Rfbv1Sqa1YspfeAiEQ50SjX5LRi93owYp
	 AaLfGn5VAvMt1UIKtqase/Vne+ca+Fxwrlt5w6wxT0du8rvImihyQC/xfmx3XkAalwKlN
	 FYQKJxLtb8gpFsXYa15ybEkXTLNyxrBzivp8DbKyePxw15+efOA4FHZSyudstCIGU4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BUzuRdBJ7P3T5RNTh+4TmQNCgYtlsJChQIW7QX9yVGE=;
	b=VssLAN2wLpKLbspSkW3hR9LPZAxd8UK2IuEIWUMU7tq8JbL278SOFISImE6rnFTOXiiD
	 6ELjyUwD76d2KanwHt0cXVZcbnQ7QgELdtOXf98ZjFt+RYgAJ8hzUVaEt51+9pd0ibVdH
	 4rUQn4yrVuJFNAI4LS1hMdNw1e3ylSFNq1ZlzTKJEn4+zg2OPxQjHuag5CaxBXZCRHCgR
	 1uuhs4pEZSVM3zBgnhObeFqS4gwt8UH2SYWEZNxOzx0BmxZbwYIlD6NeKSu3q027irwxx
	 Dkzl6B50bRWb90NOqrjtl12ho1RzMQpQBsgZUKO07Mjc5Fvs0zRhg0K1fqSNQqd1AOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JArtgKFk;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72E3606A333
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 05:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D72E3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JArtgKFk
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f75a56b914so180365ad.0
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 21:10:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798089046; x=1798693846; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BUzuRdBJ7P3T5RNTh+4TmQNCgYtlsJChQIW7QX9yVGE=;
        b=JArtgKFk0FS3eb/VbyXH2wr8zgn7oEqyJTBrF6mW7Bb369bFdXTUfOvMFZcBKSUM6Q
         F0I9VWh6Z2mNOTyA02Dpv5tWvb+bDP3CmRu5bJp3gaVYj4yBp9F561FK8Epplx+z78L/
         maLUjDzPhZhkYt+/6kDIV7ORqpx1viPY6zQ3DwUkMAPsPGJqH+w8Cyyc50rtRveqOQ72
         +S9XIfeVsQEK5iJ+FmQs9gfTVKzgYJLntWhWPqqu0k8IeXJVgdm8Gdu9S+c7xsD2YYGr
         2xUjXoDzlK2ta1/Cp//5s3k2sBWBcTxUTqAuC/HWD88WUsOqxgdB5pG9h+UbiZ1BU37s
         bR3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798089046; x=1798693846;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUzuRdBJ7P3T5RNTh+4TmQNCgYtlsJChQIW7QX9yVGE=;
        b=Dmuz5MXRWf546hWQh7ZbRpwB1D8JsohKDrcbNSmuAG6w9VVkUvyYAG/UCCUNDlBoYD
         OOZMQGUQvny2+WDB5H1gVITsveTCe/iyAd2iXVZ5jWJmu0vgIplyXx81C5Qbn4HTgMJo
         OD1K6rvSNuE7PrlC+GG38cHSRzjU0//MU4Bm+t2x8MtIyuXUJWm534rZ3hGibuYrHCWN
         gqIFrO7uLtY5pGbHXo27lgQysln0UtGcYopi5oGVjpMTXcAJF+S8LeC/Fx+SQvadJj4P
         85NAPctASCyO4pLYw7YDB32vDS6jb/6RT1VDLrYym1B3wJQEoo4vUc4CZSVBqz4lM3V+
         +qlA==
X-Forwarded-Encrypted: i=1; AL+hErEW4RYWpe05+BcDsqh6wPOOzpN+/Duwfi8qcAopFXfNWwmMBOQvJr/iZX8IAI/tX4lcZSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmMdwW/f55aQGnew8XLs/5r/bmGgUVmSkmkYVPX/uXxOoCROoS
	+vCH6KzFTgChoF2VQbEgLLr+XDnKrrdjg7axwZdC6j5L21uF7o0gkcjs2mFX6VYm1Q==
X-Gm-Gg: AZFdTZf9DD52FfBPYWnnGKTZpTjcUFP5/dso1cWYPNXaT0CQ/3Tq6J1H1tmhA+jq9Ll
	e/bq9dbDsFmjk1dMaA8cDkppj6sZYur/c/6k1RS6nG0W0Rasx6Evg8tpmdhN5Jqn/nAPzBozR+G
	wIFqET/Hhpd8CXIiqHXGder8ZrRtQqtmZWGURflBpvqpslJxlZVok3NfcSdNsZW5hXg5Zj53Mdb
	ojEGEggq8/fQFSuvb+ca+S9kB09Cp9AbZm1+371nUUM2u2ylZBpnpxVmAKSmkCsPYUL4THO2VRC
	9PS6PRbH1T7+ZIlYj714PbJyoD/Jyvkcwc+6R3r4yDY7Zm5ccYgVB6Pdr9iclzbXOlH6hV4fRTK
	2aCZq5r4c1djH7wFnCIhS2vjqLsoYiZe2ONadkIkd/C38UTpb1Xbrmxn8EBPJhkXlfon8P96Dpt
	8A3IeC2mWcElN/V4GEqqW+dmz+4tbzj/dL2V3hHvMY3xjwIRYC30dYzrKS5mJYXZ6wEbPGOoz8X
	+MVTfHc/51gxzr1QABd5i7uERZAf6LgO5VjZ/V93/ba9T4HHVZf7b+t2sskGKyPKAKr4q4BeXGF
	1Y/Yvjn+UD/nRqzkkIvO9Ozy0djFORYmD7jitq/o3DnhuMfkQ2//NzfBx5AnE/tVY411xDbxVrM
	1egwFm5nNR3S9Y/QntKQyHWRyNpKOQnM=
X-Received: by 2002:a17:903:3504:b0:2f7:6729:f4a9 with SMTP id d9443c01a7336-2f767eecc0emr6533505ad.10.1798089045645;
        Wed, 23 Dec 2026 21:10:45 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm103573775ad.46.2026.12.23.21.10.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:10:44 -0800 (PST)
Date: Wed, 23 Dec 2026 21:10:41 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, Matt Evans <matt@ozlabs.org>, 
	Raghavendra Rao Ananta <rananta@google.com>, Samiullah Khawaja <skhawaja@google.com>
Subject: Re: [PATCH v5 4/4] vfio: selftests: Test BAR write faults after
 clear_refs
Message-ID: <20261224051033.GA2545543.vipinsh@google.com>
References: <20261223002159.724622-1-almasrymina@google.com>
 <20261223002159.724622-5-almasrymina@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223002159.724622-5-almasrymina@google.com>

On Wed, 23 Dec 2026 00:21:59 +0000, Mina Almasry wrote:
> Add a regression test in vfio_pci_device_test to verify that huge_fault
> on writable MAP_SHARED VFIO PCI BAR mappings handles write faults after
> soft-dirty tracking clears VM_SOFTDIRTY and downgrades vma->vm_page_prot
> to read-only via /proc/self/clear_refs ("4").

Can you also say what the bug was? Without commit f920bde87fe6 ("vfio/pci:
pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()") the write never
completes, because the task keeps taking the same page fault, and this test
fails by timeout. That will help anyone who sees the timeout later.

> 2. Direct initial write fault on an unpopulated BAR VMA while
>    VM_SOFTDIRTY remains cleared, exercising
>    vmf_insert_pfn_pmd()/vmf_insert_pfn_pud() with FAULT_FLAG_WRITE set.

Please also mention that one run covers only one mapping size. The test
only accesses offset 0, so on x86 a BAR of 1G or more exercises the PUD path
and a smaller one the PMD path.

> +static void zap_bar_mappings(struct vfio_pci_device *device)
> +{
> +	vfio_pci_cmd_clear(device, PCI_COMMAND_MEMORY);
> +	vfio_pci_cmd_set(device, PCI_COMMAND_MEMORY);
> +}

It isn't obvious that toggling PCI_COMMAND_MEMORY zaps the BAR mappings. Can
you add a comment, e.g.:

/* Disabling memory decode zaps the BAR mappings, so the next access faults. */

Other than that,

Reviewed-by: Vipin Sharma <vipinsh@google.com>
Tested-by: Vipin Sharma <vipinsh@google.com>
