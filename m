Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681569;
	b=3TS6aKBdtDmPxwE0yQ2rdadCtc0hj+X+veUBAOH3sXwqwZzrshHv0aBD0ggv0/dG3zEm
	 S+uJ6bCAkSjgWtvbAkRJdgFmeb3WJRmwVOiWGTZ6Ang+buh+TZO74Nbewk07DJcvRChAS
	 JqLXrY2Xl4Z7j5EWD7svM86LaTxtAeoYBWghxnWq7DsU4zNzzuSyCNqjaZpQVnGjgzTA4
	 VGZv6gXe0vKq3PbgpiCQtSHW5S4f1N6KW3OdhwWiNmB2dOLeMvMnQGahyrA+nyQVGHU4s
	 T3kP08azWIphabW2l/AtYvgRZZHvJCAxmnPv4plhW6gk/nFRLX6QZKGUZJjoihTA7Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=8hcm/isYlTz+2hgIgolza/GwVQDHQS+GaRYbyMVgkYk=;
	b=ewrr9M32hXU/i8rynFybRwKhSj1bpS9WQ64P2P3qxa3w7R23IidrAYvhEF11mMvjP+RE
	 s5CyEzLqeZzvm3xOYJ1LTu37nyB4byRZx5RjMKsbW9JwV9TgtB3pClX8jwQLDkbbC4hA5
	 aiJcMAblFhacb0GLNWALNRVYqBV5VjjlvToaAS7sDBR6eyV/twSbHm9/ldZz1havLpCui
	 SLBoQnQNS86KSGfCPawPdjCQjnKIYPoXXvt0oth1INhOnM5AxtZVoMBW/zFF/10osXhUk
	 ePD0O3ryOcTMtxEnljpAyfYl/8i1gd6foEsfyNUUdYvR270eHLf0FEpxc+jzwId/3Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ClMxBNm0;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816BA606A32F
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816BA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ClMxBNm0
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso3482439a91.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681568; x=1797286368; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8hcm/isYlTz+2hgIgolza/GwVQDHQS+GaRYbyMVgkYk=;
        b=ClMxBNm0jzHP2RiQngFCYTukMtIjuMoFo9YtKYB5x8IHSQ7iO54jkP6WK5wDWaLQ8H
         yHI49KhbJLpEDYW/IyCe7twLh3xSSrZ5P4X8ZNva9aq+sqUSxSisnkvbfAGnkAvImCIY
         Ak2Iu1+bwLY5aPjp7wZquM/jzTUC+4qKe/E8SkU3rKrxug+UzelbwmKWANRzlPE6vXz9
         +F/Pb3H2ouyRbuhe4wW1z/xACTUhVYSF9l30kQClYUfwSiPf+tiCx5cjjGnyEqRCFGXo
         qSvciqGZuxKiqyaHztv0fraqX4tP5Bh3THzafylwzdFub6C0fON5pgVXyUEaGz2AK2m7
         Ssbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681568; x=1797286368;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8hcm/isYlTz+2hgIgolza/GwVQDHQS+GaRYbyMVgkYk=;
        b=QCeBumkbn7EWXmEv53TcbhBlX31Fg/UrlTvprcBEBtXR7R955posWKfmgUxdL2afbM
         xlShuZN1ZqICaGd0fsCLQGY4TK9oQyp8LUXIXJgQ6wH0pwL0Oky+byhPLbxk65a0ADVT
         GqOuWwY9j9rRJ0S9l9fm0OE89t/4ilsLNfYD2EHYpLv/Alb9U4fQxRZdRTC2FvdCXhrQ
         eR6w4qyQ/4VuVtcPLzGQLD78N/c7+BQk3OEZGsM7gDwJhkzpMMuWjJk0Z1XBVWQsobg8
         m4m0DK2b+34qUWp7bLokWaEG2gOT+8DTLjRvevcKoNkEPa7attXRvOVy5+gKksEwDX8l
         sKVQ==
X-Gm-Message-State: AB4q+uGQzt5wENAj8sfVo3lLcJnbI2CqpWxu7pGzIb0xOBr+9AH5RuVD
	nMuy2xYhRDXw6s5/OYAzFL2folA4NnwawUnd7XdbfC1ECg2KAcyQYVuTi6+Kwvveggl8qYLqWQB
	jpkZ1Yw==
X-Received: from pjyv15.prod.google.com ([2002:a17:90a:e98f:b0:3b3:aa49:9102])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3148:b0:3b5:a01a:2bde
 with SMTP id 98e67ed59e1d1-3b5e0600522mr9454593a91.20.1796681567651; Mon, 07
 Dec 2026 14:12:47 -0800 (PST)
Date: Mon,  7 Dec 2026 14:10:59 -0800
In-Reply-To: <20261119074752.1027729-1-fuad.tabba@linux.dev>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119074752.1027729-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668133024.59704.1707842770202080083.b4-ty@b4>
Subject: Re: [PATCH v2 0/7] KVM: Documentation and comment fixes
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Janosch Frank <frankja@linux.ibm.com>, 
	Claudio Imbrenda <imbrenda@linux.ibm.com>, Huacai Chen <chenhuacai@kernel.org>, 
	linux-mips@vger.kernel.org, Randy Dunlap <rdunlap@infradead.org>, 
	Zenghui Yu <yuzenghui@huawei.com>, Will Deacon <will@kernel.org>
Content-Type: text/plain; charset="utf-8"

On Thu, 19 Nov 2026 07:47:45 +0000, Fuad Tabba wrote:
> Changes since v1 [1]:
>   - Various fixes and rewordings. (Randy, Zenghui)
>   - Collected tags from Randy and Zenghui. (thanks!)
> 
> This series fixes generic KVM documentation and comments, mostly
> references to non-existent functions, structures and constants, plus a
> few other one-line fixes and typos.
> 
> [...]

Applied to kvm-x86 generic, thanks!

[1/7] Documentation: KVM: Fix references to non-existent identifiers
      https://github.com/kvm-x86/linux/commit/0ba1a9b32a01
[2/7] Documentation: KVM: Fix lock names and a lock type in locking.rst
      https://github.com/kvm-x86/linux/commit/7152619cec8d
[3/7] Documentation: KVM: Fix the function that implements halt polling
      https://github.com/kvm-x86/linux/commit/a022a78f9884
[4/7] Documentation: KVM: Drop the stale number of vCPU request flags
      https://github.com/kvm-x86/linux/commit/1004f7ff25b2
[5/7] KVM: Fix comments that refer to non-existent identifiers
      https://github.com/kvm-x86/linux/commit/19a7b5de45b9
[6/7] KVM: Fix the range of reserved arch-independent request bits
      https://github.com/kvm-x86/linux/commit/8e0ab8f7faed
[7/7] KVM: Fix typos in comments
      https://github.com/kvm-x86/linux/commit/99899e108a88

--
https://github.com/kvm-x86/linux/tree/next
