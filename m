Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000723;
	b=ayhRO5MdONesRDUu61tvQEv/70aGa44j9P176I1YCY5+U5PRmlButdZIXQVXMEpLteaS
	 a70w9T+TzllzhCEQapqQ/68hDTuwqN7TY8XhFxdiVd+PRHB0YpbW1mdDYf6q95H/GwPV+
	 zx2h8anfnrgUoQhCMyVlHT21RDxos+9/+ugxEFmSE0sjDZwt+el7ljnFCaN9NR45tOZpK
	 64GKBa8oCTKuwHaO1MgIaT3/+cpOySuA6rTdsgWkQ0UCpmKB+B/twCez3F369NgwyYuC+
	 3sHSWk2DJXAXz6JLax9FBhfb+5L/S+6ZE75sY77Hap8605KVnEa3WgRl9wqzi3905AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=vXXO+7lfOPaspbfOCaifs63lUB3/Wxk3iBskGZ/TlMw=;
	b=F3UuPJNrKn9TvvR6AjyuXDof9WtV3bLEfhNkzbXLPS+1pMn0LI+oXfmh75WFJ9ZFiKdR
	 tTeSKq+t1vWbEOy6x3TvRvkASfWgmY4yncpYTDBveacjN2W1Dwh7vnz5zV7opEL5+elJV
	 liDVuOo++KG8ZtLoCbA64DdV1SJPjXjE7TU8h75lTgAvEucJ/HXGSwDFnpihr/caRx+I/
	 dKOBmG0uLldxKS4uNHl6Q9jBXoYRUf/K3RX2HxkQ9XucLejYqpr7tUTusNTH+Hil3q5vy
	 m6gRnyDDOfY1DyC+vDby84NFMnAkXVhmCxX+0dsUfGK7trWg3STxC1iYy3RnLCcDsmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dingelish.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pksh5OMu;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55676606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 04:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55676606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dingelish.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pksh5OMu
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-866639b2dbcso991384a34.3
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 20:38:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798000722; x=1798605522; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vXXO+7lfOPaspbfOCaifs63lUB3/Wxk3iBskGZ/TlMw=;
        b=Pksh5OMuKSxEtZMgVMl11O061T2Oixy5vCJUr35jtAv5ucn4l7vTAfd51hhX9puPqe
         JbWVm9/WnabPOGsU7OOlWO3nFuPJTVO9ennNoYKZhCt25TOTCSXSgHlub6CDqftLpVCK
         4j3eu7kNPy6M81RgPMvtqXlRw9p4o9Y7ZQCVP8P6v2e3AsbQT4ZWYBAVrlS+zhTxnY/S
         0cXhcSt56PeaJ+0GOr0ZMz147C/LNyIft4rpei6H43U5gCeUEPs2hWM+jb5SU8Jop0XK
         57Odibz4uEEgWTxmzs7r9Yx3gRAp8JuNI8hGnzzk6u92C0P9rx9alAZlN8nIWloadDNZ
         JJuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798000722; x=1798605522;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vXXO+7lfOPaspbfOCaifs63lUB3/Wxk3iBskGZ/TlMw=;
        b=wEr6Aay7Z+WSZDMs2DUMFGSovV8V0lf7LIX291154D4U88Gt2M4ZX8aliqRwFxWMZK
         HlfrwSrIqschHt7GnPduVvIaMxiY5hWYAazGdXhnYwkMd03E+4b1vnAx0w8bBiYFmxTd
         885vFSc6t+b6NvuEinGyBR1Cs3vFphVRgORYy5FhMyasJOo3ag07n2th5vB5i448krHg
         OEAMqgrABNondE9cBwJ6EjP0MbWv/rHxU7IgvLTVHPaUU46O+dmJupX0A2vYJ5+0/kTN
         2KrILUKj4UnHdWj8w07nE2un1XBx6LEvM8+odcNP38DaNAPKYWLVPzQrV7MF+VCWNLf5
         BfOw==
X-Gm-Message-State: AB4q+uHPV9sfSRZK/MJL3Y30V6fxYoifoggY3Ivo9s8mvotgOKLgDzyV
	UxArdNkrRtiQPpO6F30IlPp21tLGsh8+9CwHS8s47en16ECGMl5Xh2q7j+kebvCb1Sf20qWvGMs
	Wj/xmK9ufVeQBHKjSJw==
X-Received: from otpv11.prod.google.com ([2002:a05:6830:140b:b0:866:5c11:7f7f])
 (user=dingelish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6830:6414:b0:862:a48e:24d7 with SMTP id 46e09a7af769-8668408ee70mr3646269a34.23.1798000722032;
 Tue, 22 Dec 2026 20:38:42 -0800 (PST)
Date: Tue, 22 Dec 2026 20:38:26 -0800
In-Reply-To: <20261223043827.2150645-1-dingelish@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223043827.2150645-1-dingelish@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223043827.2150645-4-dingelish@google.com>
Subject: [PATCH 3/4] i386/tdx: Implement usable_phys_bits() for TDX guests
From: Yu Ding <dingelish@google.com>
To: qemu-devel@nongnu.org
Cc: kvm@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>, Sergio Lopez <slp@redhat.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Marcelo Tosatti <mtosatti@redhat.com>, 
	Zhao Liu <zhao1.liu@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Michael Roth <michael.roth@amd.com>, 
	Yu Ding <dingelish@google.com>, qemu-stable@nongnu.org
Content-Type: text/plain; charset="UTF-8"

KVM configures a TDX Trust Domain's guest physical address width (GPAW)
from CPUID 0x80000008 EAX[23:16], i.e. cpu->guest_phys_bits, and
currently only accepts 48 or 52. The topmost GPA bit, bit 47 for GPAW-48
and bit 51 for GPAW-52, is the "shared" bit, so only the bits below it
address private memory or MMIO.

With GPAW-52, microvm currently places the 64-bit PCIe MMIO window at
[0xc000000000000, 0xfffffffffffff], so bit 51 is set in every 64-bit
BAR. When the guest accesses such a BAR, KVM's tdx_emulate_mmio()
clears the shared bit before forwarding the access to userspace
(0xc000000000000 -> 0x4000000000000). The access lands in unmapped
space, reads return zero, and modern virtio-pci devices fail to
probe with "device uses modern interface but does not have
VIRTIO_F_VERSION_1" (-EINVAL).

Implement usable_phys_bits() for TdxGuest, returning 51 for GPAW-52
and 47 for GPAW-48, so that microvm places the window below the shared
bit: [0x6000000000000, 0x7ffffffffffff] for GPAW-52 and
[0x600000000000, 0x7fffffffffff] for GPAW-48.

Fixes: 756e12e79177 ("i386: Introduce tdx-guest object")
Cc: qemu-stable@nongnu.org
Signed-off-by: Yu Ding <dingelish@google.com>
---
 target/i386/kvm/tdx.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/target/i386/kvm/tdx.c b/target/i386/kvm/tdx.c
index 52bb2ec6ce..9f46d690c6 100644
--- a/target/i386/kvm/tdx.c
+++ b/target/i386/kvm/tdx.c
@@ -966,6 +966,17 @@ static int tdx_check_features(X86ConfidentialGuest *cg, CPUState *cs)
     return 0;
 }
 
+static uint32_t tdx_usable_phys_bits(X86ConfidentialGuest *cg, CPUState *cs)
+{
+    /*
+     * KVM configures the TD guest physical address width (GPAW) from
+     * CPUID 0x80000008 EAX[23:16], i.e. guest_phys_bits, and only accepts
+     * 48 or 52.  The topmost GPA bit (bit 47 or bit 51) is the shared bit,
+     * so only the bits below it can address private memory or MMIO.
+     */
+    return X86_CPU(cs)->guest_phys_bits == 52 ? 51 : 47;
+}
+
 static int tdx_validate_attributes(TdxGuest *tdx, Error **errp)
 {
     if ((tdx->attributes & ~tdx_caps->supported_attrs)) {
@@ -1626,6 +1637,7 @@ static void tdx_guest_class_init(ObjectClass *oc, const void *data)
     x86_klass->cpu_instance_init = tdx_cpu_instance_init;
     x86_klass->adjust_cpuid_features = tdx_adjust_cpuid_features;
     x86_klass->check_features = tdx_check_features;
+    x86_klass->usable_phys_bits = tdx_usable_phys_bits;
 
     /*
      * the exit phase makes sure sev handles reset after all legacy resets
-- 
2.98.0.rc2.307.g244b56dba8-goog

