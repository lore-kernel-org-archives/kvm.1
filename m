Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798762454;
	b=eTwWFm+Bx2Bf1OMJqR5fz3Z5097ZcQbtTwNrZhxsCgOZSSeyKmthpRQSewwy075HgDwB
	 cxxayR40FpSif1BNB2tiEuz38pwCsnJXoval9Y9DE4iuVqtMpLEBn37/vXf0LT8yyiN5R
	 TEjFBAnq+YSjBGXP4Xe2B4phh95XXj/n3JqX35T8lyLjxGz1hPNVCjoMJCTOcmnkieo9f
	 QCILu4AKIeUQiE13wG6HY0wsTULWhBX1lgp0tr1bru9a1l3XgN0SrVZB8nnk6JsI2qpkp
	 gB1/YMS652s/K0QszUvLJ8A3efUIYZEzDV/6f+MS29gKd8JPqxyENug46hHUGbzO6xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QtzUFYex++dGIMhmmJYKQduqyTSmbZK8p7G8zqQXarI=;
	b=EfFsix7+Hd7K5/5M3m9OwXFHG40Tp5kvTcFpIpRSeY+yzzrDEXrkCw/3cEyWswaI9VQX
	 3P2TRYDRm6nd3krxp84S44z8gnnCWpqFgS+UGXKfpNIopTNbQ7ywKwXUdJuBlMwW3/iPY
	 VnZbGONwF7t2M3n3rfdK9sDRmoMCp1jPMpsttOPhMN18wa+Pz6lttbKhQZVEYpeCTQv/R
	 j63D+/4yO5C3ax7zc52lUjGCF9uD3o0HSNDbPg7h26+nAKqIpndPcfLE496/q9yPQRbqQ
	 6K9Qj67nM6OK4Rlb0+PbZU7zSk4fBlZWAKeMzV0jfnSuffu3zf5CFNpO2pZOCtk95Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flashbots.net;
	spf=pass smtp.mailfrom=flashbots.net;
	dkim=pass header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b=N1mL61IC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99596606A684
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 00:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99596606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=flashbots.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flashbots.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b=N1mL61IC
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86672d0af34so3573434a34.3
        for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 16:14:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798762452; cv=none;
        d=google.com; s=arc-20260327;
        b=mna2H3XN4wFExgZhNtim3sWzVDdfH3nxMB1c+VZgdkfVP+t5T8WcEEOLItPVkoDUCM
         x2xHx1uAqePIhCkHo9ZsmAp6BTwi8eqXm0ipF7xGWT4qHOwr1NFoZwqDgTFoi8iojWIl
         fJ1snm3rrIrsEJmuPyzQSafHwvkjCnwaevPM0CQNyCqcnBv6yOhuZ2HUSq/UfRBtRF4l
         66dbx7JR5guifh1knuj3UFPs9XCgvG0LpI98luVllw30O8bypCRNZ56KpilCigyBHJS1
         SB3xeoiBZrIRo9N6Y3/5ml5+cFyelZCmv/mVEiecrBo3YYC6W1dFZcHIGPvtpv4DreM2
         qMMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QtzUFYex++dGIMhmmJYKQduqyTSmbZK8p7G8zqQXarI=;
        fh=ooXphQaVFihK+Lzpy188A4Hdiw+iYs4u5UurXcTMOlg=;
        b=ikmiWzQlJVhc/bQ4tkaXINVGVFpqCMd3ZYUQmOd9K2hvov9mSFJnEk9WZYDBN17/BV
         VFWGCcmN/3tOZmXnAjy9rXJ0/kEkda7JMmHMASiVevNGy8yoNZlBvwKS0mW/r1zA6LLX
         fKuhkjhUvL2UCSE19++HY7ByYEdYzg6ocvdCMF9Ba28LJKAUOxvQ5+o5BpwDltNF3a9z
         NqGV82xyv/7+pKnJ81Cif8QU7FUVU3Oa8sxV/cll7tp3fYImhyxtI+ySQuDmwnUdKVHS
         3MpJqFxAXZNa8cAR2YK2Hz1d2v8fABcvFbrhi2lMHtmADzTeMyxb892lu464YsQzZsaX
         GeTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flashbots.net; s=google; t=1798762452; x=1799367252; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QtzUFYex++dGIMhmmJYKQduqyTSmbZK8p7G8zqQXarI=;
        b=N1mL61ICsPKZD3Etq8cEeE2tUulkQadNnlQ05VC/uMHnSDjukkN/d/qvg2LTk4nSh6
         cid9f4pbcZKnwky9yrCPGoEb/S/ytphwkYrAL5/avGY03DcFHY9Uyg4XVfD8nT7xn28T
         R2hwMRUrKXdIAZnoGadYsiGz88r89R61dsu2szP146s9HcE0M1enBpAbWd+K4QAKJrRT
         5dvVMX+dw5Po6mFeim1AJi+ISOcYOCLSeCayYKbHWr7CEZV0ru6ZQe6F8A0HWm5hI+X2
         rSy6IQNXCUxzoCp8X6nVlcPtgBxq1rAJuDI3M+c1Azvxh0lhbVZAm6ps0VTe3y0ZGivH
         85SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762452; x=1799367252;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QtzUFYex++dGIMhmmJYKQduqyTSmbZK8p7G8zqQXarI=;
        b=sDrM6M6RiEWFl0ML8D9gPs2GVsUEsWNKnFmA3VZA1EK0Cylk2B48WxHaf8IuDPt5O4
         oDGcYgRib0ldUNUT30obqEf+uwAQflnFdp7w5VBjBRlpAh7Y9wEDDLoGmfcVpEjJsLlR
         38RZ5lW+ris2owhttPvolTJQ8SNyR0TkAJRXzy+yIcTqgiZdNnIC55Cr91TE06F/8/R3
         qtXSrk6vlr7m0JQkO/oWKXMt/P8r9+cLpSHk/MYU/RGaAKSvez5fauF2hSA3l7hCmpcH
         WFgOzWnyLxcFnkuc2+jL3Ywk7KjeOa0qK0s8hlh2A/s1yuDCQefuTd1YXpc6i5pP4uzj
         9V3w==
X-Forwarded-Encrypted: i=1; AL+hErG8M27TwA1yL3Voc4Z2LRBUNklD1E2ToqIJvecHHeWJb6YfaX/zTXdNRUefSuPCXGcNg4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAO3VpKZgjx+m3TRsDgBIUbE25jl+jNyOmGPSNZaDAuzV9Ff+b
	TB9YAoL/3v8ekODB9XXODGvdRqbtQqV/D2yH3vzAW09qUCTPaYGPlKW++IdI10C3hTQs/hmvK3d
	AE7v2Ry1BS+R1+4uf9PAjICr8muydPuayErB34GiWGw==
X-Gm-Gg: AZFdTZdixxolS1hAveMcVTzJNem3mjwJ1S/WgaHBaPm9vXdeYN8LzoPJu6VBxnaliQB
	fjavNOqGnwTRYE7gY+EZXk3IgtJBh1YEzRn9MnzlvlwhmjeRMT839qdq2aoZD6PbR+2VPTa7l72
	oUnstlwZdyQW0//rb0gNyld1X74LzDeHxPlydpp8TpavdQQtKET9Gqb2oOE/8w60Hyls3CrfkPI
	kuwsfYFiicsyoejHqiERugYCcoOKIwqd+HbE0GVKcCfPggFMSCRzmFL2+axRLsw2SllBPI2Joid
	UbDolQ8pYm7GRitcu2bT1PndfFaiw71aQsK1r1fVxTLDcoO9xPt4bDqOOpCBrlylP6521q8b5Ku
	4bM/DLTIgXnKFDtfvWP6qK8Kt1WGn8aLkVkMlds4ejJC287xj+obz6jwzjyaHI1TC4fXPA7MT1M
	28rrokP7FCNKluXOFprP1U7ELJhw2N8djUapXY5rm6WNS6SIRV53zkcZsP6gN9WNUaYVPjhSvu4
	cyNNKPP8TRawJF8aqxoFJ8K7g9ON7DK5ksStz2djVpf/70jvvcBXY/TLmYq+B2njFhQJMT6+cgt
X-Received: by 2002:a05:6808:5395:b0:588:2177:92aa with SMTP id
 5614622812f47-5899d4b95b0mr21917310b6e.10.1798762452440; Thu, 31 Dec 2026
 16:14:12 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-tdx-guest-quote-poll-v4-0-d89f26854b88@flashbots.net>
 <20261125-tdx-guest-quote-poll-v4-2-d89f26854b88@flashbots.net> <ayzPZIXS3fYjISHE@intel.com>
In-Reply-To: <ayzPZIXS3fYjISHE@intel.com>
From: Moe Mahhouk <moe@flashbots.net>
Date: Fri, 1 Jan 2027 00:14:00 +0000
X-Gm-Features: Aa3M54pD6D-65NeUCEm3su0MCgoJC14X8FYzhVcU2_qxCWd3JPhfRTO15VJMYbA
Message-ID: <CAKV3HMMQmX-uU3ufp7YzktcvrNP9Es=Qh1Kkr0kMU64Yt8=ARQ@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_=5B=F0=9F=9A=A8ext=5D_Re=3A_=5BPATCH_v4_2=2F2=5D_virt=3A_tdx=2Dguest=3A_Po?=
	=?UTF-8?Q?ll_Quote_status_every_10_ms?=
To: Peter Fang <peter.fang@intel.com>
Cc: Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Dan Williams <djbw@kernel.org>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Xiaoyao Li <xiaoyao.li@intel.com>, Jun Miao <jun.miao@intel.com>, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 2026-12-23 at 23:53 -0800, Peter Fang wrote:
> "every Quote request takes at least one second" is inaccurate, since
> some requests could be processed before the buffer status is checked. I
> feel that this whole paragraph could be written in plainer language.

Agreed. v5 will say:

  The driver checks the status of a GetQuote request immediately and
  then once per second. If the Quote is not ready at the first check,
  the request takes at least one second, even if the host needs only a
  few milliseconds.

> I don't find this paragraph very useful. Not sure why it is describing
> the behavior of msleep_interruptible(). Plus, the "and adds one" seems
> wrong?

It is wrong. Commit 4381b895f544 ("timers: Remove historical extra
jiffie for timeout in msleep()") removed the extra jiffy from
msleep_interruptible(). The extra tick in my measurements comes from the
timer wheel, which rounds up. I will remove this explanation from the
changelog and from the code comment.

> Please mention why READ_ONCE() is used here when the existing code uses
> a raw read. This is a separate change.

The VMM can write the status while the guest reads it, and READ_ONCE()
marks that read. It does not change the behavior, because the loop
already reads the status again after each sleep. I will add this to the
changelog. I can also drop READ_ONCE() from this patch if you prefer.

The driver moved to drivers/attestation/intel/ in this merge window. I
will rebase and send v5 after 7.5-rc1.
