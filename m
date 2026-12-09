Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847415;
	b=jzRJw4Vh1miG5jDTqBpoAKXlVF+IReojf7MLaDEI2VCnUPdi0ZP2SzN04DqzAVchrOi/
	 ppKQ5ddNTRc+RFoyvE0h/uWaWW8JCUsML7ZunOzhE2VYbi11CzPKQEWnIayBktf5dg1aU
	 nTbdH1iP1U85IZlIXsjx4JmEQmoYABB8v8aEn27icZIIDYgR/0AyuRP6W7HAHVC4ptcAs
	 o0nM13o9SbFg8+ixZR0HnSeAqABD3QZZB+Z4eJY/J9ljJpwgKuTOwFe3XxgkckF3zf1rs
	 XfpI62kHdSPGSRavZURAjr59de1PBV6ibg4nrgNajWLKJBCqlaik/pNavc+hQkrtOuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kH8pQhkREIU74SHtQ57ILotvinGHdRLLkwynIXqi/JI=;
	b=UYAkymBWRfsYoL3m7gLOeIG12vxcGLL6p+zKzMm1fji+3OxnQ/kLxPeFsfvQe2Do4v0b
	 K+/EjSzPexkjLgGXnu3vzCDW0Zp9JdrRQ6rxEIh2XSvnuJhLeCy77oGW6QCNAsZNoVSTE
	 EUs99O75HvYy4FbxOkLrrZKl0e2M4wAh8EWiIQ6q3OydfWNTg1sWd7+TWonH2vvicHjR8
	 Cx8TMo4S1Nd2Etgr2SSBhKty8sg7jNoXLuZBaVNWAuxB80xwcq+IjSYCeLrUg2rBnzTvp
	 S/isxeGe4zyfZc+KV8TRYcmicSaZ/VpgiZJnFd/5nj3Oj925hEmm5/E03+UW4ETGDhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aK1PK1dX;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458EA606A31A
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 458EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aK1PK1dX
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04fab527eso12584035ad.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847415; x=1797452215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kH8pQhkREIU74SHtQ57ILotvinGHdRLLkwynIXqi/JI=;
        b=aK1PK1dXzhWYanVBci5l+/IrjtdAHTOym+g00m9cpE1P3cKj3k16VociAXYQ/AFQUg
         LnDUBMFljcZ6P1V7E9ImBArp1S2o+iJx3Gs7nSD110pVkGV745iavFeCxfsc4r+FRJPK
         68BlOGm450L87DByqhflH6IxPJiK8z/hioketk5WwQv2/f5ODxj8vwNIMS66yiO85TQN
         ZyMCDZtw18QuIWj2G6yb0S8KIjnGI2roFqfr9/Aa32HWDsfUVAPI7znh66Vl7XrqmiKg
         sNS8KwoFOkKky61ReyEotwqB9SwCvlxTqBTlXHQUCrbpdU1LLszN1f1JFZEzTou1DQ/v
         cPsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847415; x=1797452215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kH8pQhkREIU74SHtQ57ILotvinGHdRLLkwynIXqi/JI=;
        b=BRu3nXHZ2K0MWpH10zW0uc3I2Mxjh97ll86dLzN8cqsYjTzpBMYTeYgU7E5IEz/atL
         qIuxRSSMvZWrLeCeO5PPXUX/foqv9bN3kSmYlCtR3MaQamHmi/OHjddGBz80DKJkwh7N
         NtqKY5U+2FaD0TH8zhnddCyErGqM09Xqd2qwYJho4TlEdhQNAp8i0IiIeYp+617Y+H+l
         8dpR/gO+YQeThs/+5cJk7Cgk/i63sypfI0xRbLqyItW+YPW4P5HOgtjULLy599J1egIT
         +jtUhMiCxxmHCXbI15q57JwFVrd2hZAYUPBZM1vkB6gCkuh1baAb+G/eEP3QLSBOq6lV
         LD0Q==
X-Forwarded-Encrypted: i=1; AL+hErEN97MhMWBPGLeIpw0cu7ZFo95cObqg+RroX9RqXEC7of+W4oCdmN66VCDh5d4T2uho0ak=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6sCaJZLSajTJObY5JU7EPrCqih5W1jNDYkOmKoQYonxA5+DSd
	5j/fKVjp7UoIMLaTVerdW/4lUoVB77dt6yKADMWIvqyf+qX3rUmcwLa8dKsoRJGrCjQ=
X-Gm-Gg: AZFdTZekhGqzX8iqNuIXFODjZfFRDrTLDaIg6Fmf/a9oSfQv1vk8ytUtbMIU+RoeJ14
	v8erUSuYpIUztnHWg46qjdr5IG6wPCmx7KuQKX1uLUNyFf2SqSvbpcC49wHN7mP2PP1d9z76BxO
	gq4/UM+C+eDo8M5qjM0nBCJgm2hsDs3ib+J6hEUy5uj3ncc6Imd+B3JZW8RgrzTXTrjw9zgChsT
	gQcNGDwdwD3rUDoenIFTszdREVRWvXSNlyaz6W1OY2qoX9881SqBI9Fwx1vTeZQOXEdfMj/5iRp
	4Cv+PPPz2yPsCQuBWXrByHsXB68KREH1DwbTxfw+rC7gRApB1QORW+6ZQ08h8CRco/kpVB2+N6z
	kPAzDGcGnu5m47Wpb0bXY1W247aFFjUMEYsiCK1WXm1d7AbQVqP3H37kXHkk8CdfRF3wIUDW2VT
	gUZmNH1vEN/1rfH9HLCynB5lt5EewrKJBEKV+sVh3gzBPOWk8yS8Duj+4YShs0syPm8FCxaQtby
	Env4sxfRYvEcBwgXHkvt7JIu7M39yMOloHWmyWYxUeKDnbb2lvaKIqHpfzPqyXLTZiEv9oOm8bC
	BhAadMkzSNDbkve1qq4Tn7PCbgAPqbeTrOqsFeCLjDUNy8T+qfPveHU=
X-Received: by 2002:a17:902:f64d:b0:2e9:4175:3079 with SMTP id d9443c01a7336-2f42c3f95a8mr39718135ad.21.1796847414622;
        Wed, 09 Dec 2026 12:16:54 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:54 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com,
	kchamart@redhat.com,
	pierrick.bouvier@oss.qualcomm.com,
	peter.maydell@linaro.org,
	mst@redhat.com,
	cohuck@redhat.com,
	pbonzini@redhat.com,
	eblake@redhat.com,
	armbru@redhat.com,
	enju.kohei@fujitsu.com,
	lorenzo.pieralisi@linaro.org,
	gshan@redhat.com,
	michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 17/24] hw/arm/virt: Reserve one bit of guest physical address for RME
Date: Wed,  9 Dec 2026 14:16:20 -0600
Message-ID: <20261209201627.358877-18-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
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

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

When RME is enabled, the upper GPA bit is used to distinguish protected
from unprotected addresses. Reserve it when setting up the guest memory
map.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/virt.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 349257f53f2d..9dd89f39a044 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -4062,14 +4062,24 @@ static int virt_kvm_type(MachineState *ms, const char *type_str)
     VirtMachineState *vms = VIRT_MACHINE(ms);
     int vm_type = ms->cgs ? KVM_VM_TYPE_ARM_REALM : KVM_VM_TYPE_ARM_NORMAL;
     int max_vm_pa_size, requested_pa_size;
+    int rme_reserve_bit = 0;
     bool fixed_ipa;
 
-    max_vm_pa_size = kvm_arm_get_max_vm_ipa_size(ms, &fixed_ipa);
+    if (vm_type == KVM_VM_TYPE_ARM_REALM) {
+        /*
+         * With RME, the upper GPA bit differentiates Realm from NS memory.
+         * Reserve the upper bit to ensure that highmem devices will fit.
+         */
+        rme_reserve_bit = 1;
+    }
+
+    max_vm_pa_size = kvm_arm_get_max_vm_ipa_size(ms, &fixed_ipa) -
+                     rme_reserve_bit;
 
     /* we freeze the memory map to compute the highest gpa */
     virt_set_memmap(vms, max_vm_pa_size);
 
-    requested_pa_size = 64 - clz64(vms->highest_gpa);
+    requested_pa_size = 64 - clz64(vms->highest_gpa) + rme_reserve_bit;
 
     /*
      * KVM requires the IPA size to be at least 32 bits.
@@ -4078,11 +4088,11 @@ static int virt_kvm_type(MachineState *ms, const char *type_str)
         requested_pa_size = 32;
     }
 
-    if (requested_pa_size > max_vm_pa_size) {
+    if (requested_pa_size > max_vm_pa_size + rme_reserve_bit) {
         error_report("-m and ,maxmem option values "
                      "require an IPA range (%d bits) larger than "
                      "the one supported by the host (%d bits)",
-                     requested_pa_size, max_vm_pa_size);
+                     requested_pa_size, max_vm_pa_size + rme_reserve_bit);
         return -1;
     }
     /*
-- 
2.53.0

