Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304450;
	b=KbyqWwGyEEVtEY/Cal5PgnrhdnFKl/a1lZv4O/Bjxf10tLHvSwt9fBr8GwnghXVAJNwB
	 P41mBfkvhZdQnkjluhCXL+cbWMD5UumaSJ7T8SnJoF8ntURAx8pi4Z/ZzZQMti8QNYRIJ
	 2FbsmtqwY7DAtMVkwR9XmUFW8G4RJB+UE7VyoJzxs4JrIlHaby5lagr3GTE6GvAOmrsZH
	 b3+F8kjAR+nymjxQNZbV20aSlf3egEJ/A6S9X0MCN4iADIczWzuGOGnw7OylqzMN85XLz
	 2eLNkZ6LlMsTV2Ierc3Irx+dAr07T11FBp/+iGN+fVMwN2b9KH9ZChcpKNP8KKKYGDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304450;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=PNQR6NX43+8WvZs5yysmtckgABB6+rNeHM0uNv5sPuY=;
	b=iIc2b4dMO2UvSWyITLor6TmNgO45vuAAlmx7CHRZD4jFPCCB+9EhyfXVsT79bIYD4kW4
	 QyFe5Z9Gx9toR+tuOMCotQQpf9jXIgogroOObyC4FMj7JGJgkZwUgOnjgvbgJ58No1Vo/
	 1xyYskh0XNliEK3yP0WlP5g80qQe1nyIlGoqsCsIaAA5SYoNk6dzp67hU8MYt/J24SsxQ
	 GtO5NeyKFxZgZ12fWOkss70Cj+7wdvHe70Cx5wDS40QpX0ElUXhsijAe0tVkn7bqpXhkN
	 K9y9rROtZ1faViG0RB+HTiSOrlhHrIQ++nzE2QekV1lIx/x47+ldBcJuElDCXViQwYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AKbw34Kj;
	arc=none smtp.remote-ip=95.215.58.112
Received: from mta1.migadu.com (out-112.mta1.migadu.com [95.215.58.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51060606A333
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 13:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51060606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AKbw34Kj
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=w4FyNqyGG3bQvOf+1OAjwSIXo/QCZutbp8hj4kXyps8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796304447; v=1; x=1796909247;
 b=AKbw34KjKvGQQ4qenQknkHZkuTD5Tr822aBl018xQ8jNsookfShEKl4zOGYMH/32gmLLFb0W
 NHO6n372Qa3zr/wlwQ8Z7B5sNQ+evsSPHX4zm4+y81aReYJFQ82dGJSsvc+uChKMpzoh9a+NsVP
 ywlelX3cyZmXcSarpiIsnEoQ=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a1503acea0695af2;
	Thu, 03 Dec 2026 13:27:27 +0000
X-Mizu-Trace-ID: a1503acea0695af2
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c35549daeaso7911e87.0
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 05:27:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHdZlmpq2coC59xWQnGBD3l0FoALPe5HJRcN3xYmp/Eb+hzotuqEsVggqiJIlmnTvheTMo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gR2YpjovEGhEL9koC2FEzhZCFWC1DgVvNcCa88r85Gfw4mCwn
	oM8SVOrqbxQj3s3ZI5JJeytM+Nn0uy5zsWNkC+fR7QAAG1wDYD+7jFnCAaXuQOjEtLNZQZYLops
	4J9AEKP6vxG4bao7Z5QKLHCktdx2DNDQqRGHCWSXi
X-Received: by 2002:a05:6512:b06:b0:5c3:6caf:669b with SMTP id
 2adb3069b0e04-5c37b2cff07mr117429e87.8.1796304444355; Thu, 03 Dec 2026
 05:27:24 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125153911.106793-1-fuad.tabba@linux.dev> <20261125153911.106793-2-fuad.tabba@linux.dev>
 <axFWzuGkaLuUajj4@google.com>
In-Reply-To: <axFWzuGkaLuUajj4@google.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 3 Dec 2026 13:26:48 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwaen4fgbuFQ-P2M=EUUXuhH4DhGtZd8N-feS+ivy8krw@mail.gmail.com>
X-Gm-Features: Aa3M54qbAgs1_J-cMXqzVeZmQsAMOhwufY49O7HNdXkww77A5jgG_OSJNnHyTvI
Message-ID: <CA+EHjTwaen4fgbuFQ-P2M=EUUXuhH4DhGtZd8N-feS+ivy8krw@mail.gmail.com>
Subject: Re: [PATCH v2 01/20] KVM: arm64: Only allow ptrauth for a pVM on a
 system with full ptrauth
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Vincent,

On Thu, 03 Dec 2026 11:47:26 +0000, Vincent Donnefort
<vdonnefort@google.com> wrote:
[...]
> If we mandate both GENERIC and ADDRESS on the host, do we need to also update
> vm_has_ptrauth() to
>
>   system_has_full_ptr_auth() && (kvm_vcpu_has_feature(kvm, KVM_ARM_VCPU_PTRAUTH_ADDRESS) ||
>                                  kvm_vcpu_has_feature(kvm, KVM_ARM_VCPU_PTRAUTH_GENERIC)

I don't think we need to. EL2 masks a protected VM's vCPU features with
kvm_pkvm_vcpu_allowed_features(), so with this patch the VM only has
the ptrauth features on a system with full ptrauth.

> and pvmid_aa64isar1 to
>
>   MAX_FEAT_FUNC(GPA, IMP, vm_has_ptrauth),
>   MAX_FEAT_FUNC(GPI, IMP, vm_has_ptrauth),

That's already in mainline, as commit 50e9e6b6eb3d ("KVM: arm64: Hide
generic ptrauth from protected VMs without ptrauth").

Cheers,
/fuad
