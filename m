Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146284;
	b=PMY4W1Vsr8mFRx6DGZ1bgKk1fVHlxnrpJ/ELPJ/CXTSv98natjRjKWa+29msKJXARQjL
	 IRgbqsdbQqbb57XIvr9GflAPuhNr9E1Qzhtv5pOZhp4/cPL/mnJk1OoilJ1Na4NRlROhz
	 31eCC8fdOTqgd//72YdjeCMD2jOzyYr9jlFeU6r3mkVjTeN5oMQ0wGLrsep18EE9U9soZ
	 wyeq7V61PlkAwNSEARFY40cscVY7ptmH5aLEE4GpxzrmmLk6d2YiLhLzCJFJqDGGeTxVg
	 pCMBRD7iZ11r1B5xQa1rO9ylrhtcqr6w7RocBE7j+GOQ2iOBg6h4zszzf0ETdpTSpvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146284;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ivYBvp9Gv7+800c5tCDgz7BzBUr5k3RDs2OTa9ifN3k=;
	b=Z+uYrztcvzhjGjN29BYfScKYXjwxhRIGaVLSzDwiwGYIlnjcK1PPvUniEgpTiVceSt8u
	 NAyXFpzcGqkm8b5r3Zw3v2o9c+Jog0ALT4C+uKJzMwGqilX8q2wqISX/FnnzOAS7zHwBF
	 09uq6UL0rYNL/otsp63/olxImlPSLbtki+he3XgDVP9XWf+TdMeNiGGuDGqM+cStG20FY
	 g9Iwo00DIj3TxvY2vYVDTAGw21tmYbe16INAOjTkJkt8WqImcEREyxWq1MvJ605WYOWzk
	 jyLZRe8j0G5FMMx6av7vhsCkXQAWK2fSoRyZGrf+yt4NMjlYAfvLEBCiu0CYZTlxeYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a0mNoI6a;
	arc=none smtp.remote-ip=95.215.58.95
Received: from mta1.migadu.com (out-95.mta1.migadu.com [95.215.58.95])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AC0606A336
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 17:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7AC0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a0mNoI6a
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=V71PK3hcdhg1LksDh0RiWfFhzs8rXva+b+p+7ciwbKk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796146281; v=1; x=1796751081;
 b=a0mNoI6aeRo7pUzYu0/0h+tkylB4RCyy8FzZxXsdKF19t6ickiq60KFd+1LIgY0AQ+COA7C/
 uOMLlH0XnJLpKe1w4/OpJRGHQuHgJLjgohnpxtD6VpgaGMAXyb4juDTnsvHQ6ODuU2AW3EQhOt9
 0wU1C0oL4Rl5CXtmyjTEdFhA=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 33a36850656fe5d6;
	Tue, 01 Dec 2026 17:31:21 +0000
X-Mizu-Trace-ID: 33a36850656fe5d6
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso72358e87.1
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 09:31:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGsSH3iLOeQianiwTt4eBepbaU4hpat/7H0zYOtSEN/MoyFJVxzBSWo0JOTkJ6L/pL2qw0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8usiK7S2cIZYRuewU3CPVBjTLu7NqtQEtF7H5SPKrup2hRbAsJ
	K8/2ILjTnLZ+T4ve2X7A9wzwN3GJwCkcMA6NUwld0Le27UdywUnmpcR7AaRuhJJre4Jualy9y2v
	LuqSNyTdIdNK1r8TTXaQEH7s8BdvibtZk5UqOG++D
X-Received: by 2002:a05:6512:2557:b0:5c3:1a61:abfc with SMTP id
 2adb3069b0e04-5c31a61b5f0mr987020e87.2.1796146277656; Tue, 01 Dec 2026
 09:31:17 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-vgic-rdist-index-v1-0-1a2264239600@gmail.com> <20261201-vgic-rdist-index-v1-1-1a2264239600@gmail.com>
In-Reply-To: <20261201-vgic-rdist-index-v1-1-1a2264239600@gmail.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 1 Dec 2026 17:30:41 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxnt0kh8_kynbMT=XXpf6k6tD+_w-ZwVDUHtWKvRRtxcw@mail.gmail.com>
X-Gm-Features: Aa3M54qXWm93EVkNM5KI4JOsULXWsfmuTqd3m9TLdLx3Zux0F-Nkz0JrUkXaIjk
Message-ID: <CA+EHjTxnt0kh8_kynbMT=XXpf6k6tD+_w-ZwVDUHtWKvRRtxcw@mail.gmail.com>
Subject: Re: [PATCH 1/2] KVM: arm64: vgic-v3: Don't truncate the redistributor
 region index
To: raffaele.tranfaglia@gmail.com
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Eric Auger <eric.auger@redhat.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Raffaele,

On Tue, 1 Dec 2026 at 08:30, Raffaele Tranfaglia via B4 Relay
<devnull+raffaele.tranfaglia.gmail.com@kernel.org> wrote:
>
> From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
>
> Keep the index of a KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION attribute in a
> u32 instead of a u8.
>
> The index field of the attribute is 12 bits wide, and the redistributor
> region helpers take a u32 index, but kvm_vgic_addr() stores it in a u8.
> Indices from 256 upwards therefore alias indices 0 to 255:
>
> - reading the characteristics of region 256 returns those of region 0
>   instead of failing with -ENOENT;
> - the first region can be registered with index 256, and is then
>   recorded as region 0, although the first region must use index 0;
> - region 256 can never be registered, as its index is checked as 0.
>
> This was found by an AI coding assistant during a review of the
> KVM/arm64 ioctl paths.
>
> Fixes: 04c110932225 ("KVM: arm/arm64: Implement KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION")
> Signed-off-by: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

Tested on QEMU, running vgic_init in VHE and nVHE.

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
