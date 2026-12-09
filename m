Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807442;
	b=LgehCxXjYKWTaZnt6BqPnMXQtfjhZYgGg3O1KorlffB+bO2XntG+xF7DSVX7L9eBZrZf
	 sixDEm5bLMonVSQ6CT44cz9NP4GN6vunROQQWOM5OfdWpqnZWHC3QXjk040M9wpUSuYx9
	 TXsmyYtPIHsngIZiFapQ3FAXxr3QkPv0hd3zQirbh1ufEGKpmoHiGmqhVi/ELrk2lhZZ+
	 r3r3agXjBAGjw9+NIHPFBm+womaAFZtqk5TPf0GMuCq1umW2HAZzd+SDF4+VPF39ixZW8
	 JVkTzzkw6KhXMla3nw7ujK6rQoYqL67oNZ19YC2+ePNonkhvkFXq3fJwq6Wei0hn5PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OwfcKQFin/VhltRcs3kfeDWRDLqPq9SPAFQGE1xx+84=;
	b=e+qokYqYQO/WMNiqIk6CN9wbmh3hrHeydsjkA7RNsP9T1U8Yc9l1fLiqKrlepc52gv73
	 FV/yE2XstH4cRuYKo+cZ2EF7R84OEX9T+4H8MSHkAensSFgOXnnv3QKTq8H/M+9jpfKWc
	 GRCaj1+M9q+f3jFcAMQKQq3F4EIGA9ESPi5U6Wv276Y2LZtLbEEtelQF9y0o9tWf53GGZ
	 j6mGTc80tTMdZWtQwmeTcIyjTiS3lMr8/G3+ilTmN3P6zAQ4SAWwB3YVSEDg7Iir4GTrm
	 loob93hrI1GWnGZkZAQcUKlqPmMaVJbu99Mt/HKcqbipvM4j3IyCSe5kY6WBarfdfKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKHwZTah;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEB3606A682
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 09:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEEB3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKHwZTah
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38699cf08dfso981262eec.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 01:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807441; x=1797412241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OwfcKQFin/VhltRcs3kfeDWRDLqPq9SPAFQGE1xx+84=;
        b=bKHwZTahFrHnfj7P8quAZM6+oaF1szzDb0Ir5XyDAgYkdjOHewTFIR+kZWdmTkwHtu
         JFL49p6UbALB/qDaEn6yDfuRc9N9/n0EeObnb+3hpeIG7v3nEpaBDZgRMPVTx82CKECN
         x4c7M6Zw4F1WalGQjJhrplLPRnhGh+LRGzv7ZW6/33A105ItU0rsnc3NP8ShWV2OIDuP
         DHw4iqDNSiLd3QFwQCirP2s5L9mJdmNex6N/+lwKqbqxR9IppOkrWfm8UGg3087Sdcou
         cVbQRfENgl0HbNFT4AAzmXDB8fnQDnULaMC6bZ/EgdTZfVGK2bOtXvFwPnR0krE96KrV
         18+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807441; x=1797412241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OwfcKQFin/VhltRcs3kfeDWRDLqPq9SPAFQGE1xx+84=;
        b=JmV6BHYnsAL+nWj4PZMNsSSDg9W/zc801dDGZO+Q8Ua1++BeVVQGdRH9l+n8Snwyon
         irIHC82IvwHVnhD4M4S/UuU1KVpjKEQH8wUPbgomf7179pxjRhUjzpfY8pN788YmY3/E
         8biH1lTRbjorKuWvsYK1s3aROQl4mpRxBx/E457jMd4zv+gptzaHeapMSBPK8+lFGzZH
         m25WnbC+hIMPJvoYeK5PX6osTuPPqRReV9FPcML4Xeu4jhpoE2aAd1g1UxCQn5nUdp3B
         Z4m1nx05jfMCcdP2VIANEHWCyUFba4CyVSVvpZicaVfO8ku10cZKSeQj1MnPFQlaAL4V
         v13Q==
X-Forwarded-Encrypted: i=1; AL+hErEU9G4oD+1sTyQHn7Dalfd6+o6k5VEOopSj0PBwln7b5LvkFiZUpnpYwwncdq6G6krEwkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgOlSWlic61k8iPB6hcrAy9mz7enqOujbB3G7To0Fx5AMhhgIE
	9tYucHtOYuzvgfjVcO4zGwEsyulcQS9n+93xGzY0XLFmRob8G6fJvhGk6B/YRw==
X-Gm-Gg: AZFdTZcltNz1HVcReYcBvX4Vv3LDY39REUdNkHPZaIZLVX9OP9W6DarvOYW7U42ttuF
	9tvxPTCIrWVWu6vz8MLyB2vHCGcIM/8hLTf6sBxv76WQSRFgqI/5eC7EfSCZSaG0x0IccYcUF94
	xmqxoWYKbbFc7AozZvUJLltgr8k4+eGOzg4UaTUM1QMcWiRjNPZOYOm4G8PXgF55945dKwxsQVZ
	7c7zBp0bjXhl0eAWJGAlvKgwEwVF+NIGUZ6ad6/LnZIcftt6u05Ind0VXh+7kZSa+NEik4TdzyB
	bOWvGyKcsWhk0WAGv+N+IY8tMEuE1grmoQm84u/+WeqH+tfngpMmYVHwvzCw70tESTFlfNRHVlN
	zgy+EYfmAoyz9O3Xo/+aMlK/XOA5DQf3XF2vZxIbPY1yXexIoaOuk5qSOrpa4ql3G059YFcyCYL
	+01oViW9Tmja9fv9rFauOX5fzbAHKML7dfsFARHvJHc+n7gk5LdSGQ/Au9W2jKoaQoZAVdih6SW
	IGl/v4k8wKaXU/yPaK4D/atDv8UsWi+TUgYCPpORIGEks+qkppWd3pEHeZDDNviHWndtc6f1qSN
	dToP85PJpuxRQUbRJ6WQaGczogfa1X9NoyddGrhlvg==
X-Received: by 2002:a05:693c:2a0a:b0:387:1743:6bb7 with SMTP id 5a478bee46e88-389bc40a3bamr2244018eec.41.1796807441060;
        Wed, 09 Dec 2026 01:10:41 -0800 (PST)
Received: from 10-86-26-218.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm5755873eec.24.2026.12.09.01.10.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:10:40 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] KVM: selftests: Close /dev/sev when an SEV VM is released
Date: Wed,  9 Dec 2026 14:38:57 +0530
Message-ID: <20261209090859.205245-2-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209090859.205245-1-gokul02k@gmail.com>
References: <20261209090859.205245-1-gokul02k@gmail.com>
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

Every SEV VM opens /dev/sev and stores the descriptor in
vm->arch.sev_fd: kvm_init_vm_address_properties() does it for the SEV VM
types, and sev_vm_init() and sev_es_vm_init() for SEV VMs of the default
type. Nothing ever closes it. kvm_vm_release() does call
kvm_arch_vm_release(), however x86 never provided one: the __weak stub in
lib/kvm_util.c is empty, and arm64 is currently the only architecture
that overrides it, to close its GIC fd.

The descriptor therefore stays open for the lifetime of the process, so a
test that creates and frees SEV VMs in a loop accumulates one per VM.

Add an x86 kvm_arch_vm_release() that closes it.
kvm_init_vm_address_properties() sets vm->arch.sev_fd to -1 before
/dev/sev is opened, so only close a valid descriptor.

kvm_vm_restart() does not reopen /dev/sev, so SEV commands that take the
descriptor will not work on a VM that is restarted after a release. No
test restarts an SEV VM.

Fixes: ae20eef5323c ("KVM: selftests: Add library for creating and interacting with SEV guests")
Signed-off-by: Gokul K <gokul02k@gmail.com>
---
 tools/testing/selftests/kvm/lib/x86/processor.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/kvm/lib/x86/processor.c b/tools/testing/selftests/kvm/lib/x86/processor.c
index ee8a1715d844..b716c53b6721 100644
--- a/tools/testing/selftests/kvm/lib/x86/processor.c
+++ b/tools/testing/selftests/kvm/lib/x86/processor.c
@@ -1347,6 +1347,12 @@ void kvm_get_cpu_address_width(unsigned int *pa_bits, unsigned int *va_bits)
 	}
 }
 
+void kvm_arch_vm_release(struct kvm_vm *vm)
+{
+	if (vm->arch.sev_fd >= 0)
+		kvm_free_fd(vm->arch.sev_fd);
+}
+
 void kvm_init_vm_address_properties(struct kvm_vm *vm)
 {
 	u32 gpa_bits = kvm_cpu_property(X86_PROPERTY_GUEST_MAX_PHY_ADDR);
-- 
2.54.0


