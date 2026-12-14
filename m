Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243753;
	b=J7416V5haHVoqSNGhNRAXdnT7zwVzUuLwuEKSaCyj5cgUcvUdZwq8ucPytkBVv8PI+70
	 YLe44SS9efidX+KD3edNamy0awWjVnBowV2kGuf219aw2HOI4VP9NAy/SmPHuGaPHFrtV
	 aktdJnbpesiu8HTtYJ7JRO8Uc8vHxJme3YOIOynJSKLiGlJ19IZwPleEDbzA1TxldZpzh
	 /UOInrlDMRlPkaGbF9Bg+OCrLlWk04w/NrncWiyBwcXthSRqN2PEeaCX5aoWCIqo4oEwm
	 oI9eJo+/qa9VCk5f3iWFdo2/3tiZwPlROa/sNOLcr8h5+4RMARUMkEgBJEvyhsZ+PUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243753;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=7QYQjlhzxyBtJgD0qeQJidhSElsAq305RVIyVcUdmgo=;
	b=NnT/G9flcFa0K5p2EzqA3CmlKDACyNb5wt3rfiap62izemLR/4N38cnH0TSTgizknGQU
	 ZHd6fyNtOz+Ymhx43G3hB+Zr8QyRnnzXn6jSHjH5yTP/LquRaoISIJKfZJrVcGx0H9BpG
	 TWLBhEp6C1EgO5mUax/ehA7Ook4Yvjg5/t6CzfqYXW4hFaSI2fyL3+lqHfURpyvz2dlRT
	 RseFA7veBSnbL0TjG7Q3Nl3imUicejNJph+vxINAvfWnC6mdFKb9iOkpNj0E7ipsyrXgH
	 Zs/qRV9QwvCh/6f4rervByaH9OMcc5QAhxnmRGkLIjg334HMxolNHZDsnbAM5+/yZbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DZVCRIV3;
	arc=none smtp.remote-ip=95.215.58.138
Received: from mta1.migadu.com (out-138.mta1.migadu.com [95.215.58.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36AD8606A327
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 10:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36AD8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DZVCRIV3
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ew5h5FvSojB9GHtxlTQ1LFRjxSY58s2g1t4A+iyvqI4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797243750; v=1; x=1797848550;
 b=DZVCRIV3gxrKp9eq4Lu/wuq55gHVWQGwEZCZgJ50KPiEZ1S+pBmURjpAOSlrCskqIx0mi8r5
 MWoyTEGjdA0Aal1a70q64RdqORNOhYufGlvq164rfUBt5bZFyqMcfBX+Vt3v9HAxT+V6K8vwBaL
 XSPLxqLgzRwEBHR/2xsCVkKA=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3d02a46a4f9838f4;
	Mon, 14 Dec 2026 10:22:29 +0000
X-Mizu-Trace-ID: 3d02a46a4f9838f4
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c390766295so6078e87.1
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 02:22:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGu4+Q9rPC9lGY6Jtw6crISrsXtIHAk6hRlUfihy41ldgy/JaqXoXJT2yc2APcptY2wBVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJQkKSXIQVLe8bOuXGWRSAa3Qf301JGYhtuHQUAW9TMlLKViPm
	wtJb0W7f2NGHfJDVYFEBoe7q7MW746HLfJ3iqwi9AdFAQfQr27sb6MdGalD4pgjGvuJ8l7nHaOS
	Ho4bSaRGAVWbQcLXjl7PtBhwbjaZtzslJG6fDV85x
X-Received: by 2002:a05:6512:3d8f:b0:5c3:8538:f97 with SMTP id
 2adb3069b0e04-5c5132e33b6mr144713e87.17.1797243748729; Mon, 14 Dec 2026
 02:22:28 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214093625.3652669-1-fuad.tabba@linux.dev>
 <20261214093625.3652669-16-fuad.tabba@linux.dev> <sashiko-outbox-268235@kernel.org>
In-Reply-To: <sashiko-outbox-268235@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 14 Dec 2026 10:21:52 +0000
X-Gmail-Original-Message-ID: <CA+EHjTyM_YMRJ2wzxibV55UktBpdGjbj=7aoCDc01axdaUkJRw@mail.gmail.com>
X-Gm-Features: Aa3M54oAdyV5gAchi8ZZFVKZaB2hFLQvytHxJrt6Wqv6gOHm8RiQwxdKG7yyl5M
Message-ID: <CA+EHjTyM_YMRJ2wzxibV55UktBpdGjbj=7aoCDc01axdaUkJRw@mail.gmail.com>
Subject: Re: [PATCH v4 15/18] KVM: arm64: selftests: Add pkvm_lifecycle
 teardown test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:54, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: selftests: unsigned underflow in run_vm() masks
>   VmLck drop
[...]
> [Severity: Low]
> Can unsigned underflow in run_vm() mask a drop in VmLck during vcpu_run()?
>
> Both locked and pkvm_host_locked_vm() are size_t.  If a kernel bug unpins
> pages during vcpu_run() and VmLck drops, adding the wrapped difference
> shrinks p->locked so free_vm() still matches at teardown.  On the first run
> in create_vm(), wrapping from 0 also passes the non-zero p->locked check.
>
> Similarly, locked - pkvm_host_locked_vm() in free_vm() wraps if VmLck
> increases across kvm_vm_free().  Asserting after >= locked in run_vm() and
> locked >= after in free_vm() would catch both directly.

The wrap is correct. p->locked is still the net of what the VM's runs
added, and free_vm() fails on a mismatch in either direction.

Cheers,
/fuad
