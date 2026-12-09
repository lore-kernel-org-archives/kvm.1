Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847399;
	b=Ru+yMeSthC/MQkvwA8NhLtUxBV3C0N44J8cS4uRpZUV0TpWr2a/y/50ZnvWfoZK27jg8
	 CfwPDKs0cA1kCpsYjcozrIt6GQnYdQJzcCnRu7MMKN9e9hOBF7NfOClJVJoRgGBx04CQB
	 1UnEu5WeIf95zMo8AjQ8D9fFvTejeMPp9crSQBMXkyiShG9nEoCUbuW894njkxDiJai1q
	 JGHxcr4QaIDCDAG/57EM8BDukWmgphflrBNcCKhDFFKwATMtBfXH2vHCqwRzE0ZLe94zl
	 a9AonMHoixm3BRdjstsCC8fg6gRx51v3w59M1LGgdlXNMTo4nr0eC4modTNUrYTjT0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e6cGpCW9ua2cMf+lJeF3kZN84gK1Yf677YZr+Kh5B/8=;
	b=aSC+bMS+acGaFvXkosOEXOIrBYvisO2TnrZMcUxWsDc2iraWntDGMWtl2tUSbOkXWr41
	 mXtkGKTu5lHgvZMIK6eZZ9uJF9LK1UQsfSdVtP/PhEnHHaDSJz504jH8CsECpMMJNADw7
	 F+obVIZrDXwpt4fx2rqJLEvtTa3VA5sNGaApC4GyAl/Ah5S+xOLjqaQKyFvwkrkNh6v5H
	 uVQ6VjHaybm9h6t9O5UXDVcBm51VhIrCMb1tYCk89AgGu29hTTx80+wAve5QeiymZ/YqD
	 L3VTpWcZHZ3ACw2kbZ1NGPicHB/NsMZxpwPjeEjW/L2By80OEhoylSDpCs/oGoUvqkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IKmLHjsk;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E377606A32D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E377606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IKmLHjsk
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f01f296937so12379605ad.3
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847399; x=1797452199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e6cGpCW9ua2cMf+lJeF3kZN84gK1Yf677YZr+Kh5B/8=;
        b=IKmLHjskQOLEH5cKz9uALlHrt3/bToNu+9QiGMEcoMZ+o6n85DvqBlQGCv1994HqKE
         WBVaM5NJwSJbX4MA+83k9Sxuo5Zz2Ol1G4IlS86cDKY4Yvb+muQG7wtfQ3sea7HaVUe+
         /B4bgAnfXdgJBz+6tiCnVxi2/bRTbiD2qrTL+PxEleCpjg/u6L8XXMstB/ANRBuYhNSS
         yB/qYHkDFwFIjrGdx5FahM/Osd/J/Gh97waZLmtBiU3YDstQXWX95Pp6TadXchZKH2Pg
         TsyvHp6DsoO3S6Czgcl+vtfi89Dd4O+oPnTt4j8100GYEIxR7rYKq3TP/iXZhLPsbry6
         Nu/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847399; x=1797452199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e6cGpCW9ua2cMf+lJeF3kZN84gK1Yf677YZr+Kh5B/8=;
        b=TTGVMi6Jxg28ggojVxEnfPqzjudS203neZ9pYDpqf92d1+axDPHa6xqS60OGOGh+tJ
         +1EEMFy3DCZ8XghcKCYdxiv4VENNzieZaJ//Poq5uT6ikwNcWRTH3yMxhyAj/1itdLdt
         e4IwiwuWs08QIN7q8rnLJSdGxMsP/cgMDaKqVfCDYeuORcgH/dMMOmXkL8JKl8LcQ4Xl
         a6Gv5y8Qo0TVmp9mA0yj+nuKbfGe0N26WL5awSe5JnoI1QAdjulP2WkB4ZJI72DLicBX
         iiy4+gTQoNkTqAeoVmuMUPQvYhIxVKz2TnBxdmpKj9VK49YFz95jDd/D9bPoCmWHhy96
         QPww==
X-Forwarded-Encrypted: i=1; AL+hErHOOnLEDyI1RLNwxvvnwHJuRLlPrxDrbghGyENK7BbXE0egmpa1nVOERiat2SkzEuI2rYU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEC/l/Es+BeHJGj1ohMFwsQpJfrOVpL56xfBHMNhqpmawemk/Za
	mni9Kh4BjlqD6BNbFqyAaiTRtFqszw+VzY02O7mO50a4yEjEbNXLJN09OMwEJnqpHmg=
X-Gm-Gg: AZFdTZe53WsZU/OeFeDAublpJr+qa/WQNQy6HvnYxFu6yESqK7gCL76uWignRbg1lzl
	tw6WI/XGzpiJTPsVJnhbkycuMOK0pm6qeTuiMsiH3E1AcawpFisQBzYkBIRJnQMG2NSMng4J/nF
	upxkuAvTrgBkqzzfYPFGVEoFigVvxt6GhDCZOEmQessegIbCUgF3HkPtVwYtjWotzfvqDSw4JEt
	vYQhJhD7NH76nY++jPaMZAnamuF2l8QlvVpy7OcXpYFDgZAXXQKaIAoQXmuBvVTwNWw6cWVhuX/
	tJNiLJ3JukrKdDc2aOFm/k8RXjaxYF/Zf640KPA6jlvCWKYLM1xTXeAda2NIcOqtSPfFUNdA9Qh
	aUaobPXlmZUcbeHfWnrX8OfNJsny4ivWaxrwKCOb9W+DEDg65MGSfq2mK9xK8B5XatkV3CuQl4L
	gc5VO30upP83PFHrmFyxeMQDwAP41o9XCUcsrqR+7yso5jlmicDUpbQ3pukHJl6IFQEkeyyTMf5
	Db8qc7vRuaCQRIPC67dWqjG2R2XxoSkmfeUDjAUtFy1WNt3PMdw3NVgGLAYjpNmod/J8pk+p4AA
	08JzrNQvDrpJ0WBPMs99NaI4D/8SrYFAvK5gP5qh8tTjmy1lvStLHaY=
X-Received: by 2002:a17:902:da8d:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f42c42f517mr42308565ad.21.1796847398707;
        Wed, 09 Dec 2026 12:16:38 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:38 -0800 (PST)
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
Subject: [PATCH v7 06/24] target/arm/kvm: Create scratch Realm VM when requested
Date: Wed,  9 Dec 2026 14:16:09 -0600
Message-ID: <20261209201627.358877-7-mathieu.poirier@linaro.org>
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

When a Realm is requested, create a scratch Realm VM by setting bit 30
of the argument given to the KVM_CREATE_VM ioctl().  Bit 7-0 are reserved
for the guest PA size.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 941951a9bc05..63a3e78efd53 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -110,6 +110,8 @@ bool kvm_arm_create_scratch_host_vcpu(int *fdarray,
                                       struct kvm_vcpu_init *init, Error **errp)
 {
     int ret = 0, kvmfd = -1, vmfd = -1, cpufd = -1;
+    MachineState *ms = MACHINE(qdev_get_machine());
+    int vm_type = ms->cgs ? KVM_VM_TYPE_ARM_REALM : KVM_VM_TYPE_ARM_NORMAL;
     int max_vm_pa_size;
 
     kvmfd = qemu_open_old("/dev/kvm", O_RDWR);
@@ -122,7 +124,7 @@ bool kvm_arm_create_scratch_host_vcpu(int *fdarray,
         max_vm_pa_size = 0;
     }
     do {
-        vmfd = ioctl(kvmfd, KVM_CREATE_VM, max_vm_pa_size);
+        vmfd = ioctl(kvmfd, KVM_CREATE_VM, max_vm_pa_size | vm_type);
     } while (vmfd == -1 && errno == EINTR);
     if (vmfd < 0) {
         error_setg_errno(errp, errno, "Failed to create the scratch VM");
-- 
2.53.0

