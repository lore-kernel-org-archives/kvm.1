Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000717;
	b=pEFyI8vwzt6Hw5JuJsYye6oiH2PMPymnEJ7y2bAHzFgUsPUgDeooNWSwkiKF0oQgUzo2
	 euN8DanWvuE/b2UQWzRjXIEp+U/YaEIrQkr1qkhD5XMTx7+xLT+rzqZxO21vBtjx2CZz3
	 xq7zXChFFs1lsUYY5hMLBWxSqgfXtjOPF3L00TlhjPQAvKzugftZbW7vGUhdVXQDcR2ea
	 gRrOh1Fa6CrXAAe/VktMD2re+9cXQPDXPcAoDnxZGQ5GwIjiZhrf8N9p4oCwphCETiPtQ
	 hVC3rcoDyDw7LRzFmGetij0udusNmQW4/2be81aJvBgI/3zed/w0AESCzn/kySGsvXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=56P09kZbZOIWL0GdS64WDQUCFheR+XsWODCHa2H8ZAM=;
	b=BR9fmDp2bKybgi1O/jjOS0SMmQIsrG89W2ANH/IEa+qm4laQiXALw5DQM//1UjklLqP7
	 96YQbp3h6XR5cdhiAmw3nky+tGWdb7lph0Bth45l1NxEyjxD9CVTrPy0OP3vrCL6d1YNU
	 ZeGt71L/ROV43p4ETj1SJpbzwjD77n39qZjdk1PxC6aoWXxXDCthXZwNYCYeJpYUGf6N6
	 0uWWM5WQOuv6uZ6FzusmyttAAP2YNyl3FHSOkLFkZw+3r/jx8ivN48/Lf8454ALI78uDM
	 n4VMonGw4ecNXa/iGUpFiQbC8est2rqHxgNbspHV6BiJibeocb+R02ZYy+27gWax97A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dingelish.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V4V0GS4Y;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E59606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 04:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E59606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dingelish.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V4V0GS4Y
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa7b42477so2367005eec.1
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 20:38:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798000716; x=1798605516; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=56P09kZbZOIWL0GdS64WDQUCFheR+XsWODCHa2H8ZAM=;
        b=V4V0GS4YhsDt7/AK6Epeq4beR6PJOU8+1tAjAjgCCWVfiTY+zmpQpO/5l6Ah/NWYlh
         JT/CwKso5HPBhUu7SBRDgUwPcfgFonBtdVwCLU1bmECSs4VzgxAhZJbdErDbfEnyeZr/
         CWjCUv2uF+x3XX9dGWwVaZaT22bikyKN82xcRDvKSFvVcbiCSzh/XQXlCWXnQLfuMtSR
         aRcetgWrJ8qGS41LEaakcAVOrBGp8A6lwJVSk7MFtZMA2llZayqysA+mA0f4iMs9WCB8
         yZgNIQpbF/NbrmmsH6WMKWCJDx8ky6KFvI967VSWqJ7nT+B5f1dzCtdZ7ZNRRzHwI1lC
         K8UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798000716; x=1798605516;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=56P09kZbZOIWL0GdS64WDQUCFheR+XsWODCHa2H8ZAM=;
        b=cPhUCESMdDK6nlaUDIGoLFT7lBerLcBYq8S5cwny3eqYG1wqK3D7f0ndXsupBMWX14
         ey00PWGathwtAOtftE8sWpwhvwzOnGtVdNbIlVyuNSefu6kDJWAUshMmzsCgWSrRX6dQ
         +AA+qKfrApEx8jR6wLD17AHG/5Kg0ZOJtQSc9DXp9iSyRUHn1p+Kw8JMzBASrmWOLsWO
         4XxBBfx86cyH90iTu4JrkSPaApZo8kt46yEc8s78l+6oInsQCaypZ4lrCG0v25xvmpLq
         vokCIUDyQvwcqisxAB0+DMz4dsAnWtl4ZVZb0RVa6zNWSUt7ouoBxCjd/oooQf33DaCl
         hGvg==
X-Gm-Message-State: AB4q+uGFlSWKMEjusYiSkkDjz+jMIlGeFnN1tyL9yOXmEY/EjEHrhw3y
	yO1B7Pq7dcwJqgV36GIsc2AwrpIldULJey7HyNaGWASH5K//aLHOb6/lMCJcfplEIqNSI4+voXK
	bEkEs82rlfB8hmN+OCw==
X-Received: from dycpr2.prod.google.com ([2002:a05:7301:fd82:b0:389:e4b7:496e])
 (user=dingelish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:3b1a:b0:38d:8e2:1cae with SMTP id 5a478bee46e88-38d08e2207fmr2179433eec.26.1798000715571;
 Tue, 22 Dec 2026 20:38:35 -0800 (PST)
Date: Tue, 22 Dec 2026 20:38:24 -0800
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
Message-ID: <20261223043827.2150645-2-dingelish@google.com>
Subject: [PATCH 1/4] hw/i386/microvm: Use guest_phys_bits for PCIe MMIO64 when non-zero
From: Yu Ding <dingelish@google.com>
To: qemu-devel@nongnu.org
Cc: kvm@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>, Sergio Lopez <slp@redhat.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Marcelo Tosatti <mtosatti@redhat.com>, 
	Zhao Liu <zhao1.liu@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Michael Roth <michael.roth@amd.com>, 
	Yu Ding <dingelish@google.com>, qemu-stable@nongnu.org
Content-Type: text/plain; charset="UTF-8"

microvm_devices_init() places the GPEX 64-bit PCIe MMIO window in the
topmost 25% of the address space derived from first_cpu->phys_bits.

When guest_phys_bits is smaller than phys_bits (for example on hosts
limited to 4-level EPT/NPT, or with guest-phys-bits=48 on a
52-bit host), the window ends up above the highest guest physical
address that KVM can map, so 64-bit BARs assigned from it are
unreachable.

Prefer cpu->guest_phys_bits when it is non-zero and fall back to
cpu->phys_bits otherwise. guest_phys_bits defaults to 0 under TCG,
so the TCG microvm ACPI tables used by bios-tables-test are unchanged.

Fixes: 8c2d9f9a38aa ("microvm/pcie: add 64bit mmio window")
Cc: qemu-stable@nongnu.org
Signed-off-by: Yu Ding <dingelish@google.com>
---
 hw/i386/microvm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/hw/i386/microvm.c b/hw/i386/microvm.c
index 18983a363b..21a1e5e78a 100644
--- a/hw/i386/microvm.c
+++ b/hw/i386/microvm.c
@@ -229,7 +229,10 @@ static void microvm_devices_init(MicrovmMachineState *mms)
 
     if (x86_machine_is_acpi_enabled(x86ms) && mms->pcie == ON_OFF_AUTO_ON) {
         /* use topmost 25% of the address space available */
-        hwaddr phys_size = (hwaddr)1 << X86_CPU(first_cpu)->phys_bits;
+        X86CPU *cpu = X86_CPU(first_cpu);
+        uint32_t phys_bits = cpu->guest_phys_bits ?
+                             cpu->guest_phys_bits : cpu->phys_bits;
+        hwaddr phys_size = (hwaddr)1 << phys_bits;
         if (phys_size > 0x1000000ll) {
             mms->gpex.mmio64.size = phys_size / 4;
             mms->gpex.mmio64.base = phys_size - mms->gpex.mmio64.size;
-- 
2.98.0.rc2.307.g244b56dba8-goog

