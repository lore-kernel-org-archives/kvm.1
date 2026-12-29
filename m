Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571206;
	b=E67WmWtZGJqlPg+PGq7+bvDV2qSzonaN7NcggHcKR8m+eqLJNKXW9Fj71iy4LZZi4aqb
	 wUCdjsWhtPCDBogiR2OukeVrUDYdEvPa2fhrrEDzwQrWMmEF1QAVtw4WVfacNkwpfmHgh
	 g+YBBtfGzeIknaXy3xT3b543yYHO6rIEscmmKSy1IyESqET6Y7C1J1yYNDGJ+nAIDlMri
	 eWzvae4rPspNw7piTMgHJIo+xFOndXtEMsWVPDL+djEcehz8tvQFplN2RkLdXX0j9nyly
	 tfUMQ4+Z7uctIDwBcV8mjG9khwdM1cmi4tiy4+f9SmmrCQgqwHG4ZGCfvfiBv30E9Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zK5mmv5wljJeIRZ5IPtcP16eWaJ5JryED5BZhHOJdY4=;
	b=N6vh9iuSQWcnmy5SWRWaHu3hZ0P1bPKJ3b0sWZ43VeWdAsw7jG6n+1A1iok3YQN2WhCv
	 s9EQC8/M0AbA76V+QiGcAdI71qmA34p58f0TFXiU3Csn0lVfg4Cb/0DI7zUL7OKYOqeZe
	 VWgJQ+l0EYT/dUvPX2gV6kAkulL7qoBBxvDlsutSvZx0LmfMzvnGi3uXjAIN4T9bZ0zjy
	 BxncW1Us6dReJBdYfRS+ZMbN7USyASVAV9JsT2uyfnkL8q3+pexP3pdC+ZwHaBRMZH++d
	 tmFQem8WtsJUWaJXswFKW3CCIFfb27FHl9CjsP/9kETFIQL0QMOejT2PQ4FhMvODDkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Vq3oYkML;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B40606A335
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 19:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B40606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Vq3oYkML
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so2895316b3a.3
        for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 11:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798571206; x=1799176006; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zK5mmv5wljJeIRZ5IPtcP16eWaJ5JryED5BZhHOJdY4=;
        b=Vq3oYkMLzeSSY3FS6AgD7Guj9tm5OYE+w6HflknewD8Y0EIJ7ghqb2ePQ+KP2K0QtV
         lgkt6NDybI3S/KeBlG0ocFMNl+ri6Dioh2F2ZkDdP4+3A4VULs+Mg9bqGzjQSXzy17Oq
         FdxGIKB1SottE0KmCZv565qq5HwiKC4npyomI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571206; x=1799176006;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zK5mmv5wljJeIRZ5IPtcP16eWaJ5JryED5BZhHOJdY4=;
        b=ks+4LkCFG6xQVEtDVLb5vcbzIXeQBMebJkoS+YT0UiNloItxRWkpm+prdH/MJjDTKK
         Vzz0umCK+FBQXAU1ncfs5YdQAI5A/G4C9LXBlzeIfOFtIre/1la1jfeGzVLkzB8Sj/GU
         X3hXgmEJIiuDSYy8BAJm5bcl/KmZ9qB8ir0cIa/574NrqmV0CrrO8pld7NFMLYDEYD/a
         8893LpJ8IBFqPf4P8dbp5ZAfQ0HaFrD0xln0Ak8V78TMERH/CDttncMJsuVGZQZy2f7a
         8lZXUDm+bSyoJVl8GLcD3X4GAg+02QkNqnXqC7aR1QE0M3SeOUT9SMpBdYyppG+TcCwG
         +GaQ==
X-Forwarded-Encrypted: i=1; AL+hErGpL/sZW6JUmAWEhjPLu01eCinUxcPxuR48cNILNVnl+MMjPo+1ppYmWBacp+kxqNm/o9w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZTDbmT4ythV1bIKrRJLCh9k+fsD9HzuRUfadPyVnBSWyeCQKy
	U0IMDHIleelZabrsYkmJG5xMFNvqqAA3yYfi4UUcoy5MwGGQGhBzHmdggwmNmKrXLA==
X-Gm-Gg: AZFdTZf0Wp1ajk1mQ3xV0pqviVe3Fq/370O3embUrED4s8BmEprxvaX4MY2pW5nWz/y
	oXocWR1J+8UJnefa9LnH8n0DhVh4bFBfZdZ20H7f51p3BvoJkoyfR7YGPhXkVgwHl454rHhNcz9
	Y79bPGTeh6q2WSxSTgW5XvtPw3CbOAiXGnJcxWf3otSZOOvP7kN0Vz5iZEpYd+4o4qiW8hOlSuN
	96FZ5Urk+XZK6TkcLGUoM6Gc8Y6Y3bac3TClc4pRetFx0iMTBz/ajKJchuGa8vRPuMQnzvQNvVt
	0nfP00YpL9dKxbPJNb6a6u4npka8Zo/kfSeOaEWGSJk8eznbX1ZDFCPmooZ1kcE6GXQ+bRcyb2D
	l8Rlv9TvT/kJX3UaS6we76wATyVwJ4zbqGRkGV7TwdNRJ9XfhrdsQRlxqV0DR/OGJLUdxliBP0V
	f/ndx53v/ELHkTngbGbA9ImYI51PTv+XLaoXdPUjT1z+eR8/LLvmGW3W7tpjyqlE1k2J8981X/B
	4cSM8QPtQpN0l4QEB9lKY00ddi/Nbdn89PkuEWMUYa7BbDoQBdup0dn14PbjAwy4KwpfTNIQxca
	fKvhm4htF8YjMKQDN3afVkR7l1/yVrdyJXlFsUClzqKj6fl9U/UjOb3miiAY6ZZRBT2wBbniVTq
	AC3K9HJryuPXT/Ry0ihu4fvFt0TL7SP/Ubtngq/jySK3OVQ==
X-Received: by 2002:a17:90b:3803:b0:3bc:e1de:f548 with SMTP id 98e67ed59e1d1-3bce1def966mr873425a91.34.1798571205716;
        Tue, 29 Dec 2026 11:06:45 -0800 (PST)
Received: from ubiquity (c-67-182-156-18.hsd1.wa.comcast.net. [67.182.156.18])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm3848857a91.3.2026.12.29.11.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:06:45 -0800 (PST)
Date: Tue, 29 Dec 2026 19:06:43 +0000
From: Venkatesh Srinivas <venkateshs@chromium.org>
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>
Cc: bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com,
	iommu@lists.linux.dev, joro@8bytes.org, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org, mingo@redhat.com, pbonzini@redhat.com,
	robin.murphy@arm.com, seanjc@google.com,
	suravee.suthikulpanit@amd.com, tglx@kernel.org,
	vasant.hegde@amd.com, will@kernel.org, x86@kernel.org
Subject: Re: [PATCH v2 2/2] KVM: SVM: Wake vCPUs with pending IRQs when the
 GA log overflows
Message-ID: <azQEw7cpGwQR9Z9M@ubiquity>
References: <20261217144344.508071-3-guanghuifeng@linux.alibaba.com>
 <20261224080719.180959-1-guanghuifeng@linux.alibaba.com>
 <20261224080719.180959-3-guanghuifeng@linux.alibaba.com>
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
In-Reply-To: <20261224080719.180959-3-guanghuifeng@linux.alibaba.com>

On Thu, Dec 24, 2026 at 04:07:19PM +0800, Guanghui Feng wrote:
> Register the GA log overflow notifier exported by the AMD IOMMU driver
> to compensate for wakeup notifications discarded on overflow, a gap
> left by commit af47b0a24058 ("iommu/amd: Handle GALog overflows").  A
> single delayed work item on system_dfl_long_wq coalesces overflow
> bursts, and scans are rate-limited to a minimum interval of 100ms
> between admissions under kvm_lock.  That interval separates the starts
> of two granted scans, not an end-to-end bound on wakeup latency.
> 
> The scan walks vm_list under kvm_lock for its whole duration, with no
> allocation and no VM references, and reads the IRR backing page
> directly to wake vCPUs with pending interrupts.  It does not filter on
> blocking state or APICv activation: both checks are racy and a hard
> filter could skip the wakeup this scan exists to recover.  GA log
> overflows are rare, so the long lock hold is acceptable; cond_resched()
> between VMs yields the CPU but not kvm_lock.
> 
> On teardown, unregister the notifier and wait for synchronize_rcu()
> before cancel_delayed_work_sync() so no new work can be queued.
>

FYI - we've hit this bug internally and were cooking a similar patch
patch series [1] to fix it.

Tested your series w/ our internal repro (uses XHCI), it at least does
avoid this problem. Reviewing the patches now.

Thanks,
--
[1]: https://linux-review.googlesource.com/c/linux/kernel/git/torvalds/linux/+/31402
