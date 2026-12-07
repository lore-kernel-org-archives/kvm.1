Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682694;
	b=gEhv6qUdp/nIFUARpcKZSO2DuMGcqOquh/dSSEI+ZYOzotNjHrGn/pI6FbFs06FxuJZF
	 27RFRD7HrrzCyDuD41lcxJZNOJ82rRnl7fQuRzOyXUBBGWS5azDBjrvCGFNQmu+fSlj8I
	 yOsiCpMHhJ2qTRadtIsCK/Xy3PaFQ8mL2rMQqsmyil28EDc9ixNwGbGr5e4svAtc2TUPM
	 pePqHSHiVzPD4nr8Ea735SB8iCE3NvkE+KyKOUy+2qQJlDgzc4HltXfQq93I89BzdxlCg
	 6y8s671/fdaMdIJU7M8M1XxbEvZ699fFA2o9RJP0Q61iElSXZ/MiFrxCqzXNv3UtXkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gwEfdmABoZZwc6L4iJGgm4VefUtOX6X83asapFUKuz8=;
	b=aBbgS2Ih67WgyL7xRPRnFRVWHbjw3UjLB5MSnYQ9O9J9or9P+n5hTn6u1eQPti5XaLeH
	 Q/3Oo0FvQIXKFEp8tnBKulNCMlc49gu1FsRFNb05ufRWflHi0CKmTTZvKRF7DqQMpIFQo
	 loQN8vpTs1aGccMfJPPVhS85LuXHfjqV0rOMYoFhLE+m79Z1oyn1/GiH6TaI1I93Q5iYv
	 /p8L+3tXy3/0l9SxNqb8FSAzkl8H8bEyGmHu7AzArJxuQc23lRc7/FuYD4JJa7dkCAd0h
	 DHgZxpRD0c9zCRZzLh3EtaZv0DbaCJ+sOgJyFKtdgRyEu2NKnySLqpAOQBOo1n79x8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lH75SHXJ;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70ED1606A68E
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70ED1606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lH75SHXJ
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b63224f15cso2962673a91.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796682694; x=1797287494; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gwEfdmABoZZwc6L4iJGgm4VefUtOX6X83asapFUKuz8=;
        b=lH75SHXJRbsDtxZjbtM7c6nqmkMXApJ1pqZYHNbsyG4kuDNUaOmWH8XvMqN99qThMh
         lAZOX5wbc0WomnRCdAb3qj2J9EYbHlT5oRdS2BMzGl5F/aR6eGZeivIOCmETsi8hbySm
         pZTd8Q5DX944MYuwC592Ar5HgihIDyXu/65qqYyI/0odfWb0BjK3Wb0kDG6FGHAapcvH
         EX4HoqSF1yVmRhCJPudlc3SpoupSYwvV0oaWcpWQWWt6Gf8q1kOtsrDCdIsfzwF/UeyE
         0RDnmrc3wa9//A2GUNOln9ec1lSd96pZT9ur0PO6qwPLXODAptvc4GAXdEOxbAr8sKyA
         57Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682694; x=1797287494;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gwEfdmABoZZwc6L4iJGgm4VefUtOX6X83asapFUKuz8=;
        b=VDsSodB4uoNDBdDnzz8Tk2dDuAa7R8bFazxudIyU8W4j1FMKi9UJNEAqtHsRvtkndF
         YCu4yO88k7eX9uga82j0nbbPwlgRIcD9Rl2XKc98ks14bgydrIHbk4CfD9VSgWVpNAVk
         m5L1uQhldRg3lshnpgsc7t0zn2Wtfvueyt4kv6bGpOxmUNQgQ4OU3qQbO8+GEDHcFPby
         MCWIpztXZQ2bO1G1620nc978daZd4YoRCZOdaU7pmEqrKPQA+RI3vYSL6L4+pqznXo+d
         4vLGkeQpffP7kFlRkpg5wKpTmQvEbdBkMYh8xcK4vo01vSWomWCM56Alq9HNDcvSFD5Q
         Yvgg==
X-Forwarded-Encrypted: i=1; AL+hErG7vXMkHVaEbEvWX9ZMcv/52C1bEa+FJVAFDQIP1aypCyqUppiqXlI99ryK8cXfpjwQ7pY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+Kz2msfbqQWWeYe/kdHJQ4oEw85ppwFjnqB6z4UPCjslgLgcI
	Qnki2qNAXgL0lhZmYkyKZIpcSWS8enpjt3yV3+13mByhjibZ1J5DIvyZt+YD/GessienUyDKEl2
	xO2J1IQ==
X-Received: from pjne2.prod.google.com ([2002:a17:90a:8182:b0:3a5:f1d:43a6])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:2f84:b0:3b0:9e42:b67c
 with SMTP id 98e67ed59e1d1-3b5e069b2b6mr11777828a91.61.1796682693682; Mon, 07
 Dec 2026 14:31:33 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:57 -0800
In-Reply-To: <20261028081658.1228484-1-binbin.wu@linux.intel.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261028081658.1228484-1-binbin.wu@linux.intel.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668144171.60654.5032182419150192690.b4-ty@b4>
Subject: Re: [PATCH v6 0/4] KVM: TDX: Validate directly configurable CPUID bits
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Binbin Wu <binbin.wu@linux.intel.com>
Cc: pbonzini@redhat.com, dave.hansen@linux.intel.com, 
	andrew.cooper3@citrix.com, nik.borisov@suse.com, kas@kernel.org, 
	rick.p.edgecombe@intel.com, xiaoyao.li@intel.com, chao.gao@intel.com, 
	tony.lindgren@linux.intel.com, kishen.maloor@intel.com, dedekind1@gmail.com
Content-Type: text/plain; charset="utf-8"

On Wed, 28 Oct 2026 16:16:53 +0800, Binbin Wu wrote:
> This is a quick respin of the TDX CPUID validation series (v5 [1]) to
> address Rick's changelog comments [2] and to rebase on top of Sean's TDX
> CPUID fixes series [3], which this series depends on.  Also, patch 4 now
> ignores the index for non-indexed CPUID functions when looking up the
> allowlist, as userspace isn't required to zero it.
> 
> I think this version is in good shape.  If there are no further concerns,
> I'd appreciate it if this could be considered for queueing.
> 
> [...]

Applied to kvm-x86 vmx, thanks!

[1/4] KVM: TDX: Track configurable CPUID bits allowed by KVM
      https://github.com/kvm-x86/linux/commit/9bfd44e712a1
[2/4] KVM: TDX: Add CORE_CAPABILITIES to the allowlist
      https://github.com/kvm-x86/linux/commit/55bab3ad2ff0
[3/4] KVM: TDX: Report only KVM-allowed CPUID bits in KVM_TDX_CAPABILITIES
      https://github.com/kvm-x86/linux/commit/388881d55050
[4/4] KVM: TDX: Validate userspace CPUID input for KVM_TDX_INIT_VM
      https://github.com/kvm-x86/linux/commit/7bdbbe4fdda0

--
https://github.com/kvm-x86/linux/tree/next
