Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797692569;
	b=C/UGpCoE4YgaUg2rZz512AnfsSy9tfiIfR2PaNk5BIxFTDeylO+mNY3xM6Yx9F+kbX/P
	 5Nr2gHf87orcnE1wqBl3WcFuuPWNkOqoS+n745A+QJfRlF5yHIAqMj75Ldeg0fwYpL33X
	 5LE07ZeQSGq3q5jzYK94LN3Nyzf7BzxPT8Z1+PV2wYE7t6OZR8MztAFJ7aFHmB3PLLQTY
	 KTSP0KE+Gmt3vNvojPtntCkMfJp45zSfcSjJkdoniZRJeFzqTvGTdF3tDUyJfJSAI2v2w
	 MRbYRKU6fWxaOJjM7EF4kezZqc/DMvmwgM/Vbhj4ot1/iah60qunfI1omu/TQWkt2ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SLG4Zj63GxQlJCvet4GW2bshNaErQMhx6B+72arrKiA=;
	b=Nc2pcgEoz3I6wa8NGX4nmTUVGQh+sTDmgIWPLg2pzum3QFanxOIFVvwl5Bz57AYhVcIo
	 BgBsYB0H3X3MfAwMrw22S1xCbqmEyl2u4Ff7EqO+dB1SYcB7aLt4Khjq4xdtcVy8H3Wnk
	 ECXBHKA8bOm4LfkVlWHM/+hHXDgdQpvnXxBuTGDIKltDaxgV07s8eVZMHwXgS7f33uUHw
	 sLpr2A6xb69HgMVVQs7FZ1YIm3teweeqyrHgs9Z1LJWjqlyvy9ZbL1cf6b9xACeC1A74i
	 AmMBaT2GzTN7oedVkZiTg8hM+hq4Q5CWrzoXilf3rZ8+6G1XWLKGEe5DaxZfwGDLG0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lo1ns8NQ;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7434606A32F
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 15:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7434606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lo1ns8NQ
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so636615eec.1
        for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 07:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797692568; x=1798297368; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SLG4Zj63GxQlJCvet4GW2bshNaErQMhx6B+72arrKiA=;
        b=Lo1ns8NQwvfPDCKQX2c6Q4Ga5mYFgrECCLZa4sb0stGEf/BCyczXEL/RkyGOnP960I
         MKjLUnG0iWtPlCWWRZbNs/TFdHHey31l4C17p/U6TfPPTwm1F4R60cpf/Uq0LYcl/aXU
         WY98v05qu7N8bQgZpJdPvAHkvBb1XiSWT8Wd8tS2qyRbynNKASWY9P4BLZGIPzMvBCeV
         O9ej6INK2qO/013EutQM/u7nVp/LBatuORRnc+e/HuOZGQPCSEibXMzu7vDe2bbRhB18
         yggj5WQiHMia5VCfEdYcOb+WaYkMuueTybXf6D8RqSWdMS1lt0Jq5Wo8X1I/raVrhAn5
         QWnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797692568; x=1798297368;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SLG4Zj63GxQlJCvet4GW2bshNaErQMhx6B+72arrKiA=;
        b=TKmTHbiX2m4xmXKwoBlyHtrxvNdokQ7V9VWa+Oqoc3oR5yCvZz8SRQ7p/egX5ff/4u
         j7uoags1//GWYBd90waJ84GfLTt99uZrprQhcQ8UY5yQJDpm54HUnXbUQPYwKeEqBNLx
         pBxnmfhTpjuxrHrud58UIuyvUVA4/soi+OzfgnkEMthhFuvOnMlbd7R5UWJHGH1ydXRQ
         i8z61+14Oul9pL0w6CLukjmoCfHy0bDjACjCC6xS52B3hpfDwBJbY8qUn9IMhGEnbRsY
         h3rXz/zIgYJ9ezKzHXGa42U7h2BE9SQJ25UlryOUX0/IeWJw/N2SO3cRuxXkYVpL5dt0
         sbbQ==
X-Gm-Message-State: AB4q+uEsn8LR9eRU2OAFFKnYMjENX3rB67YbD3VWR6Y3AOfP3LzVoMtA
	RroP5btZUpx2Jgzo8XGAO26W1xXSxGxmJ7cfFf+IV3x3qvUE7NKRRn/1V2zdN+sJPCmohzZeH6B
	lLw==
X-Gm-Gg: AZFdTZcKQVQ/UvO+ltjOEn/eTo2dzu3mef7JCHQ+CIMFVMTywAy3laeKkzlqSSEBJS4
	wFrW6BUf5kXT2tzkB3rdvBt8QhaVCN5qzMqNiqrVN/cV9EJmrrgu5YxAbOxJ66he9vid2SDnE0I
	3cnmRigTpzK4lMERj+a9k8YC3ptwfFRgydV0D/Cs9DHiFo0855fjEQe1/eiTwsdCf+ZRU9Ss0lr
	c/HYJdTTq3+UiFqYtIgLh5TNusaKKcPElUZcZsrrp3OHxqwzwRv9uWr7Bvu59ohu4VGGkdjM5c+
	QnfptNObc7zH3R0IOqkjwb49m7Wm1i57cmmZ0BPZRSDiMCf1OTOSQtxUvtjJKlU3/ntDSzU4Svo
	dq9KSg+yMFpz6r8xi6ct8ZoFkg141sMql9V41De2E2YnVIZJctJwQVyimQI+KleQvJZ2JEnGIvX
	rxvN4CFVLuUUm0Q38YpwDOOFbdW7lBmvG9gugXA0e8Tvz+yX/A2GvBwKnUHcH8qaxN71qoQGWDZ
	MDGnXav2UqCw84e5EnQnrdmYA1eulnIqPRf2SyeCRHqdBXdfVhMu+3Q+hKnX0Odq9FvUFaVcksp
	0Y4OkzzMnkoBw/t3tYPH0/kOczQncEV9dindtA1SfbCJiBnbj8ogC/JgvQ==
X-Received: by 2002:a05:7300:7244:b0:386:c960:278 with SMTP id 5a478bee46e88-38a9a3621b1mr2974950eec.17.1797692567679;
        Sat, 19 Dec 2026 07:02:47 -0800 (PST)
Received: from [127.0.0.1] (ec2-35-78-125-86.ap-northeast-1.compute.amazonaws.com. [35.78.125.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm8408082eec.24.2026.12.19.07.02.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:02:47 -0800 (PST)
Message-ID: <6b269c97.4e338e4d.35c78d.8a07@mx.google.com>
Date: Sat, 19 Dec 2026 07:02:47 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: kvm@vger.kernel.org
Cc: seanjc@google.com, pbonzini@redhat.com, x86@kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7] KVM: x86/mmu: Wait for lockless SPTE walkers before
 freeing shadow pages
In-Reply-To: <sashiko-outbox-279236@kernel.org>
References: <sashiko-outbox-279236@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thanks for the review.  I intentionally kept the synchronization in
kvm_mmu_commit_zap_page() via kvm_flush_remote_tlbs_sync() rather than
moving it into __hv_flush_remote_tlbs_range().

Moving it into the Hyper-V full-flush path (even gated on !range) would
also add vCPU scanning and possible IPIs to full flushes that never free
shadow pages, including large range flushes that fall back to a full flush
and TDP MMU VMs after shadow_root_allocated is set; that was the over-broad
wait raised in the earlier v4 review.  kvm_mmu_commit_zap_page() is the only
path that frees shadow page headers, so the sync helper is scoped there,
kvm_flush_remote_tlbs() keeps its existing contract and barrier comment
(referenced by x86.c and powerpc.c), and future arch callbacks get the same
synchronization.

If maintainers prefer keeping the workaround in arch/x86/kvm/kvm_onhyperv.c,
I'm happy to respin that way; otherwise I'll leave the current version as is.

Hang Nan
