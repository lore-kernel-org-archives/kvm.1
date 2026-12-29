Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525071;
	b=fjx2O8UlP1gRz46eY0ytLlEbKFxDM1vtFaFjIWjP0zP8cQbsnW9VRXnkl696N/OtA9M6
	 B/LEzYpee90buxfPY67fIKO28T2by5A1kd5Pf0NSOwa25/68tXH28gDt8EaiJ+leI8MPS
	 40sccmzyqoNO9335+qsPS+j6E3FyRZovD6JmwPJgJ/YBTT/Z0Cip4EJeKnyZbPdJnZa+G
	 IQahqac21NgFj2IDyICm/Fj1EXDcYTZnixWeegITNlFH5GpXHfRPtrO60gF3w93KPE6ky
	 uWbr9iPItzmzqKke4XUf2msuD6LlESUoVKkjKEhka1HEBpVmV07Mn2lSckw0/1jfeGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rdxuuLcBmWSNl+gK9gvswKL7UBsuk5oQWAHKITxWdrc=;
	b=dojdkKHZhFx5uESbPght9XTtlBqlwUhfOYwHXbznNwM9O+2OsHwg4ZVZ5cE6MwDuVZ4P
	 xPilR+zE28DPie/sYzrvYcjJ7YEAO9Cn0DxxQ1QJo8obBj8usoxMRj/for97m2IisqPvU
	 vN7rKU0vIPYqnQxWmWBa3PElbwdclTYbdTILnPdpkM9THe5vkU5Ynouis//4CAY8B8ljJ
	 5vz/uWyxTb3irFjxCbMxBat6O0o8Q7YqkLMxBvXi474BN5nVHdUpThCgwqEkyTSLiiiFz
	 WF2f6TfIgxdpbHrlvukGQmij4qUKP3ftrjSrvRRkn3qDTLPKx0NW4rcDz9mMppvQiNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YGR/C8ro";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F75606A31F
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 06:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F75606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGR/C8ro
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38d03109f4cso4128469eec.0
        for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 22:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798525070; x=1799129870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rdxuuLcBmWSNl+gK9gvswKL7UBsuk5oQWAHKITxWdrc=;
        b=YGR/C8roeA3toYzISEKGMATxtUVKj9rdatE0F86+KEc4wNKD/zz13u4fUOI2KW8K0/
         ktzXzSraQIh62brEloSZmic4CzNLd/L+Jx6Zm3sfFI+yYCKmg7hZp8rPQAFHGWZUGq1u
         77ouDAURGDkddsoSYDL05f1wude00hekzCj8dSaSPKi5Y39b3QIJGLcA0LfEH/iBJVo7
         o3T2xVZDT+22GlJwNS+MqG091xl/eEepOWnKbrSJTvn1wMxeuLPWiTaAtff8Lv37T5Jw
         xcM7aS5hxlE6/lEVcywjQ0ChjQhig+9qL+Im6cXxdQ+XCtDJ6VUJGjSkqOWTXbwb8FN4
         ebHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798525070; x=1799129870;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rdxuuLcBmWSNl+gK9gvswKL7UBsuk5oQWAHKITxWdrc=;
        b=wbYjZykIDNEUy5VN/beq7QvIR507ox+m2zAicE2m63ANz8Ciql4pz86iGrdyOB4AKB
         i4uj/qf6VBDV+rlqEHAc0PfXAQgycIMjFCqb6SLHP+VsFSlSYaQq76hsZymc2t5RabtV
         R3txSaHUx8MPW2E+HH2lE/SrPaX5Eiymh5CNwM6MqXex0LPCEppMXkz2W2rHvnZv1w9x
         tw+ATukJsvNyLgFU8Wl7WJbGTODXUAbUohrvzvacToMQc335aVNOuNLHL7lfMJus1+tv
         /TAognOK54W8X/ms4VXI3lILe0rsY4Utr9PhAc62DSPFmXACEItiWFseCmIayvH5ME1z
         3yaw==
X-Forwarded-Encrypted: i=1; AL+hErGpHyijpFACULdDBPad6ziK6UTf8+sbT9Kd+2z26CJpuH6Liekv1WKyZpSARmO+1DXqoFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4Ao957F6tuzVWJ25RB0RexvOhV34fHZior/0FaIfGD6g7AI13
	lCC3o8GL2FYHhRgtfHolRLahfKBMW0o8OXCDxUZDrKSwfaO8ribbFas1
X-Gm-Gg: AZFdTZfuxz1EqXuYh980yZAbuAQY5MX7sbrOA93q+kvpe5ZSfRrkIqkkgGU9kqefmb7
	SI9ZjJ7gicMdBrSMdZv3mxk9NA+4285bpFUDjV78tuWzs6PAZZXVaTkS3TvIc0InW8m6u8DcBYz
	Y+i/xClY4HWM78oZ0cphqCdUSmRIos4mMXq2GXFOm7yOYs182vM7khp4DH0Kwd60GHagiRt9rmw
	fzF62Jgnp2uiBgyKm4QzXEXYAPrLlYMQoygot3hs+G4JdB17Sg4xTWYJIiJI5K1zHOl73AItBwm
	Vn38RFgZ9WUs66OfQ+yfdSyDztW7l3nWxSiyc+hOTvESJ6mLjD020RMpxg8SfSRO7CtiJQXUky4
	PRq2ftIGRrzKrNCOyVu7aVu2M5qRO8MssdkhlWT4Hea208fVdqQ9HISM7UA+SSf167EjKQpXehD
	HnGpmBWYXGkQGK2dR5n5WxGft/oh8r0sdd48zXzrVgtUSUP3XYC01YYNERDvEVTxwcVNBSPs0dq
	9qtxdK6rNc4lPuxKpp7MUHqzVvV24G3x+pQMOs0g0RdWw5fzphlO6J4dbUGjE7ZFxtCj1YNpcy0
	Ly8mOwNXT3Hlw+ThdT8rPNLcyyeh/QDZx2Og9As+eKLA1Jo8iPtw4NfRL0mC
X-Received: by 2002:a05:7300:dc05:b0:38a:91d3:1ccd with SMTP id 5a478bee46e88-38b182066a6mr32556322eec.5.1798525069582;
        Mon, 28 Dec 2026 22:17:49 -0800 (PST)
Received: from amd.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm46071363eec.7.2026.12.28.22.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:17:49 -0800 (PST)
From: Priyanka Mani <priyankamani2100@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: x86: ioapic: Return initialized data on invalid-size read
Date: Tue, 29 Dec 2026 06:17:19 +0000
Message-ID: <5cbde0aa093a09fd19d24ecc95965d077d696140.1798524776.git.priyankamani2100@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Zero the output buffer when the guest reads the in-kernel I/O APIC with an
unsupported access size.  ioapic_mmio_read() only fills the buffer for 1,
2, 4 and 8 byte reads, but reports success for all sizes, i.e. it tells the
caller that the read was handled without having written any data.

The guest can generate such a read with an access that starts in the page
below the I/O APIC and leaves a 3, 5, 6 or 7 byte fragment for the I/O
APIC, or with a far pointer load, e.g. LFS with a 32-bit operand size reads
six bytes.  As the buffer is the emulator's read cache, which isn't cleared
between instructions, the guest gets back stale data from a previously
emulated read instead of a sane value.

picdev_read() had the same flaw, which was fixed in the same way by
commit c1a6bff28cbf ("kvm: x86: i8259: return initialized data on
invalid-size read").

Fixes: 1fd4f2a5ed8f ("KVM: In-kernel I/O APIC model")
Signed-off-by: Priyanka Mani <priyankamani2100@gmail.com>
---
 arch/x86/kvm/ioapic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/x86/kvm/ioapic.c b/arch/x86/kvm/ioapic.c
index df15d940181c..af24b6690e82 100644
--- a/arch/x86/kvm/ioapic.c
+++ b/arch/x86/kvm/ioapic.c
@@ -647,6 +647,7 @@ static int ioapic_mmio_read(struct kvm_vcpu *vcpu, struct kvm_io_device *this,
 		memcpy(val, (char *)&result, len);
 		break;
 	default:
+		memset(val, 0, len);
 		pr_warn_ratelimited("ioapic: wrong length %d\n", len);
 	}
 	return 0;

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.43.0

