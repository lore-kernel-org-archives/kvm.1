Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271952;
	b=1RjlWPfhwwWzsS4XHpbYP6DF5OpEOf9+kPVs5+ND76ltU6r4bcimn0VcrOy9zH7gGZUq
	 TslI4x6gdgw149+ZL69amucnMitSKwSrK0E72vNjI1dNFwOtwDG8ik21+6fD+ToA8YCqs
	 uIBpjv+Q2ijKJH94YzURyQf42l9iN8he0lDuH7iU61CT/NTMCFD5apE/nvbiMyu234Xmr
	 ELJw/la5wsyFDKcuqvGJClaC3RGs25AJn42FNNoDdMygFC7Pp068sSOw/xCc897cI3Mxq
	 GtIqtGtzdNiQOlVPCr7rp4pa/bt+rCcWQ0HSKmHdgBSwOMdl2lHEFSoETPY1cEXWV0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=16I/Ux0pbm6Jehuz9UE9aTk8nGBm1TDV99yR7mrV5mg=;
	b=bXiXusJX9WoPczimdUDnnUAFdyRU9+XeDlnRnge8rmCFj5vY79l87UodAJG8/0RhqK+/
	 pGG1U6L5Vi5+wXTy6t3fq/rWIZ2ScmXQyrqY9NI0UmJoONzsljiLntGviK1Pbw9Lj7uWB
	 mEY+7yAmbEjhhK+m0yJy4qZHAOFo31IFuP4dWfM1ssSmHNjMWspE3yzH4Lgbu3K7S4dJE
	 rtqYCnt54Yxrg8ldkyF+y2G6Q+I+4P8xgSG022BIkIW4DkKDHF+Lf7Fb3HvPOcWLitWx6
	 Sw7mbrt8/GzjbmCnu5s+TIWDBgGpcTqiRwK1dMtc25rA/lZKi2NoHsI1OBMKNZRZVHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LRU97cIk;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AC1606A322
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 18:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74AC1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LRU97cIk
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce18f535d81so1476339a12.3
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 10:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271952; x=1797876752; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=16I/Ux0pbm6Jehuz9UE9aTk8nGBm1TDV99yR7mrV5mg=;
        b=LRU97cIk8W9lp2EXUSJ69XqaFT3JPtbu2dsb+3IaPLsVMLk+2jt/pr7Ihu0sJdyCro
         Hx8T2LoGyfD4tZOvCjmBD5xZxphJC4YpPCl3cwuhlldlAPvTumFj4e7tEsxahAz19tFP
         7Upqbzo5vS8Zy//JYku1ftlO1bi3ZEboqGa6Ld67vQtm29CGYV+A+o0juIwmSMw4a7QX
         k12amZH0sgs32w1aKypYCGSS4FPJk/PLUnJS9HzJvbnTWxFGL5wXvd5FfggRHtMda5i0
         ZslllIoyE5j4UawVOwCL3AO9wlNZmpmY4orUiGWtsVk8Me1bX1W4v0adqf2BcX/qbSTd
         R1cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271952; x=1797876752;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16I/Ux0pbm6Jehuz9UE9aTk8nGBm1TDV99yR7mrV5mg=;
        b=z40AaYBwjHNwksexWG/AK1+3wqJa3w77W7nS1IT0r4IuuZcxJ2tFNTrJzAAjf2ttai
         yUDCAY1qOYYM/W9pnNComJoFWbi4ZLOFcrVCc9Iqir0M/cvSnnGAnLJsCubrL4IFl/55
         zP9MyOCRP0zrm8qxFIboxUYRMgWywT51La+LBwFHj00jX54M5zHldUE1fh1QHAiFFaLy
         /oye4GzTd9Xiax1h0jtrZcGUp750nqeIRFW0XBNt2/FugiuMHjADWUm9UutnhAx0xerM
         JFVXAh2k57CWx9qJpsj5uDqJ06C8QoswHbvWUoikPh33dwx44/1xCRYqBUsETVmGv39u
         GPrw==
X-Forwarded-Encrypted: i=1; AL+hErGL1kse2jS3Bu0aKT9KPCJBQBfZ47+cMKkjmrfvHS3xXYAUqFIY4KnrFuXs+r+R+JnwjD8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CeaCIH/SEL9zgAgTWFxr/FDqyF2PwFX+wAnj6Pn13IqQkrepk
	OlrheviJqk5XQMG4ULF6gEyDIfM72kPNP05gcmrMHCe2IQ/M02kPuSabnuIaNjnzkCZaB8rzV5B
	VP+A1Mg==
X-Received: from pgby6-n2.prod.google.com ([2002:a05:6a02:6506:20b0:ce1:5aba:2380])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:6116:b0:424:7898:4828
 with SMTP id adf61e73a8af0-42478986a99mr4219165637.23.1797271951613; Mon, 14
 Dec 2026 10:12:31 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:30 -0800
In-Reply-To: <20261214081221.34097-1-kartikey406@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214081221.34097-1-kartikey406@gmail.com>
Message-ID: <ayAxjk9s6dCtVQwK@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: x86/xen: Fix IRQs left disabled in runstate update
 on PREEMPT_RT
From: Sean Christopherson <seanjc@google.com>
To: Deepanshu Kartikey <kartikey406@gmail.com>
Cc: dwmw2@infradead.org, paul@xen.org, pbonzini@redhat.com, tglx@kernel.org, 
	mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, 
	syzbot+9163f51a35c2f0823135@syzkaller.appspotmail.com
Content-Type: text/plain; charset="us-ascii"

On Mon, Dec 14, 2026, Deepanshu Kartikey wrote:
> kvm_xen_update_runstate_guest() takes the GPC locks with a manual
> local_irq_save() + read_trylock() when called from an atomic context,
> but releases them with read_unlock_irqrestore().
> 
> On PREEMPT_RT, rwlock_t is a sleeping lock and the _irqsave/_irqrestore
> variants do not touch the IRQ state, so read_unlock_irqrestore() ignores
> @flags. IRQs disabled by local_irq_save() are then never re-enabled and
> the syscall returns to userspace with IRQs off:
> 
>   WARNING: syscall 16 left IRQs disabled
> 
> Add kvm_xen_gpc_read_unlock(), which releases the lock with
> read_unlock() + local_irq_restore() on the atomic path, matching how it
> was acquired, and keeps read_unlock_irqrestore() on the non-atomic path.
> Use it on all exits that previously called read_unlock_irqrestore().

Please dedup against lore.kernel.org before posting.  This is a long-known
issue, and is being addressed by switching away from rwlocks entirely.

https://lore.kernel.org/all/20261105020104.2507083-9-dwmw2@infradead.org
