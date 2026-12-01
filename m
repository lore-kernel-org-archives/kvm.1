Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116009;
	b=MkefW/EAG6SYjOSxilfMN3sT+r+ZA3a0BtmruciiIwlkEzPFUlIaxiyjcJhJVFjBIFqI
	 AE7GdrVzEUnEOI2B5f/5VEZFqPqL6+yVW0hMfd/+EIrlBhxvkCweZWFL7vuEvvU4mk49S
	 XDd0tOR5wnIIsMlThRy26ZPoV8LvR7fsVcRXXojsOrOeDUpAclE0wRZvD4a7X+k4z0hgw
	 Y9eBzktj53CjTNRp/0T2I1jI71NCmx2dM3Kb21iSXWr4UFaU/mNeXKWgg3mfHIrR+CAuE
	 fK6r9Cn2UfqFyYPIzsqR7oUyzC7BCeAUwAX5/MY9MEaLfzk3VquegKtH3wpq7nrp5eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uM892ULXkUQKbUkajascDqEdr6zJEyweK8pVyRNqRSc=;
	b=qWsO0pdPrKbEzwjEq5iXZbwElGEx2jJWGHFP5LlI/r9l9aV+9D1X7ha16UalDIaHxVfV
	 xAB1CiyYvKPA88+3ZHQiM6SpXulz3xL1Re0SVH+78Xi+P779tgb0l+QOGr91+oc87e5Jb
	 gDTAvNuaYx4ZfyRnqeJ+t/ac8mVsBiuxkcOD2U9SAjpZd5tEu/AgB4QDGkvwTFR/qKrSs
	 iEPuuE5+GWgK85wo+LUnzUF0gitTvGjDheJHqQg7kXFU3NTzT9zJ86XFjjo98j//+9UFu
	 ORFMPH2/XVNMb2/PsGgc0YDHqUWs4dIjr2pJhI9g6Aqk4UZRCyPLPzEhXA4NepRNZew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFm4jGFe;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33931606A320
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 09:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33931606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFm4jGFe
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a3c08d6928so17533734c88.0
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 01:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116008; x=1796720808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uM892ULXkUQKbUkajascDqEdr6zJEyweK8pVyRNqRSc=;
        b=yFm4jGFeKna8DjGfEFJB//jGyjpHN5gSpL4jy2UJ61cKhRSxSeIbPobQSxDQv2b5bK
         yQGzCntROw5b4r5wurNr4oTq9KOJCcNbyYTUT/kRVBcM1kg+mV0hkS3TxoGsNzsbXFCz
         Yc1I8A5MG1+0i4iyAScvkB0oFXcvRxhFRJW4ac+K3PWFipp/2Psuo5VDa3FyM5iwB6+o
         PETBrbeNvFu47QT7BZkyC5sWK0QKelm4Q8+He9qSBcRQOGhmxU/A8Z/ZsowU8EmdDRtp
         uozNgrn7ULmEncsVRoO0B+EOK8H5euH1zCZIXjpqo3jzuCCj36qOZltmWSIy/X+PQ82W
         Faqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116008; x=1796720808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uM892ULXkUQKbUkajascDqEdr6zJEyweK8pVyRNqRSc=;
        b=LeyH2rlLBc/hMTQCYHmYD8p4gNAEz0Ms+6wABZfVkWU4Ouo7D3ByfBPTC/UudE9LL7
         JhTkUYMz7if3rIo00izMjx8E6d5wvikCOf3AtOpILMss9bZ2eeJy/KtyzF8ehq+PL9cK
         7L/qgN1zJtet1bLxH2cbv1w6zekW/CFxsJgBUsquTVam7Bvki3ihOVbQ+tXYCuGqF6Ck
         kXo5qFEZSoUHVSNnu/9FF0wxmI15Y2AhPIU3R6zBG0qKTD5ClMJvaniYVLEHAnTHyWTB
         o7FyJiDq+Yaez9VOXwLDRgVfgerB10X3pzEyy2A9dP2sfcN3JxOdCqIlowGQUkTPD/7J
         BIGw==
X-Forwarded-Encrypted: i=1; AL+hErGz+tTnEU2CnrBADjJcU8rxNIBkT+ljGwvgkxdOvcVE3cUiIld8j3x9C5B4TULf/gEn+eQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WntgXoofcKnV3W8cE0W7hDvgmG27kZZQn0t75OMpEBCeGbuKJ
	RABT5TRYDFWpyng//0gqVrP4NzEk9pl6lh32DqQrNvQPijj0jQV+MzwS
X-Gm-Gg: AZFdTZczGa/GN0W0L27/heKo6jIfhG2EzCFJ2afGu1NnNrCryX8MHJ7lGFPH/ocA1Ws
	l8BE32Yx7R4HoJXPOKI4t7SQW+LTn/lWrWJLRoozHGJ4GSFLgopPchCABqz791dNqE3qVLgtMRr
	Wu+DEEh/86UYgZqFRv0vRD62nCBQz5AMRLVfBbM2qYdGsZtJWcUaIHK/qB4QXWG1NVC69ZrkBmz
	RDBzQ2cobDVDajZByVwkZDBRH2LR0yyhGKpI1x/ajSp0aV9uel1XYfofGOiJJYm/dZhz0hHYiu2
	3zDX/Ug+PbqnlQftRpIC6cFpD0QwIMNTAbWMWzcsaa46PU17k+Zkyw6Yc8MhgiwArWDEEDYurnj
	ZsMSmsnMZLcVe1Tflq/YUG0Xp+0bomgF8dH/8LnXT1pV4WtPIlZeHsjKOomOcOmCblna8Um8Qve
	O/Aojt9vB+KhKgOS66y0OCjovgzmyGwozz4ZRdovxGHD8N/DahYD9VteC2/swdLbEYE2fEy3MCs
	1I6AEb/1Av9qEOOQ22k8BHA7DL9e27EQzP9bZpPpi7eu2i5pK1PlvLBSMvXoHdmKD6vcjm68xx4
	kKHihA8DHbnkzHsSTWxyeP3P6ZHWXkQn0uxP2xNyMw==
X-Received: by 2002:a05:701b:2319:b0:14a:5284:1bf5 with SMTP id a92af1059eb24-1b55686d5a5mr30828220c88.13.1796116008016;
        Tue, 01 Dec 2026 01:06:48 -0800 (PST)
Received: from 10-86-27-207.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm81273733c88.3.2026.12.01.01.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:06:47 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] KVM: selftests: Close /dev/sev when an SEV VM is released
Date: Tue,  1 Dec 2026 14:36:30 +0530
Message-ID: <20261201090632.2482795-2-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201090632.2482795-1-gokul02k@gmail.com>
References: <20261201090632.2482795-1-gokul02k@gmail.com>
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

Add an x86 kvm_arch_vm_release() that closes it, mirroring arm64.
vm->arch.sev_fd is -1 unless one was opened, so guard on that.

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


