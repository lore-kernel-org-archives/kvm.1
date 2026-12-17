Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543515;
	b=AIVVt0qtYPMwCa0JB49JfrgtDdG4HnDMKB0lp234g5tUBCT7+1BV2Go3o6PMNF8uUdkA
	 Cm+GY8fVsDMvO8V+Eru5+0tWPIw5Vfib8rudoHVhBg26LODFIGq4wa6nrap3Tqgo2i0D4
	 flv40ArPwFr0x1js0iuvdXyaK8P1FF3vnJ61RrSxqiEE1W8drrPPE2wXRsqOvqiZ6VJ12
	 8ojHUSl9hj4Tm3uTN+bGFHIjX+uarwjZTKrjtNoqO9OrQbaNIZqwjGf1Esn6iJfJTtwcC
	 0H7Php9bMbJg+8EgV8H1sqQ5GKXS+2hR5amEto2YiN73gcAGlWUx/Fq/kNM5O9oVfjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/mw9MRLyLESc8KIvtqveP6obTMbEMi6oIn8oBDFbEyA=;
	b=k6fSNHEMhud1LcpKRTRN4E62CXb7JQpL4+UGQy9R+QSCUYPHPE51v8T08YNIhmindrCv
	 ivFD2Dbj3mYfIYPIYPFJ03K76S62N9k5AkOwp0C+1HfEbZ1NWrEBxxKUiFxyN5R5BDMRp
	 irRwTHoYx7nCvEe0tr46nxPlsSQA6XD5oxi9NESePUbuM+12RZMsSQOR9BZNNmwxrD/Ht
	 B5sniPCoFCc9Uv4oWC5Oi4Hn303Hu4ih4Xs5bGWqvVCl45sIfz9CV14x/qn3Mv8HzxWT7
	 eJckmlZ3LqRpsNrCzBzg1xwUNkk/2AcXBo3NiTCMdTLVLSsXOaIFFnM4t+F8/bguzyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KSdpLkIt;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B13606A329
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B13606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KSdpLkIt
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e62bd929acso820561b3a.1
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543514; x=1798148314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/mw9MRLyLESc8KIvtqveP6obTMbEMi6oIn8oBDFbEyA=;
        b=KSdpLkItoRtUoMP3btEqLkciwmFF2VtSEl58Cw4QwiZUoQGFP8V7vlmeGbWTfgnGQA
         Dejn5FchF2rK9LJiob/d3jGRrOonrgrslfYpIImj54eNjONxhAs7bkwvs/sivqrMCHoi
         6tc7F7ENM8AuUiuRjh2X9MHi50+6tlhLNQ+adKjGPzUCGdXEQs6w3FvlID/uPU+my3zR
         eCfG/DVjUW/BBK+s2rsR11nvhPLCu5Zlo9oz1hDUTD6+SrEFcnkYp8nlQDTXFxiw6n9v
         nZ0Jblmmc7ayUt9OXP8GGCUNVpthhrarPGZWkxMrSHPeR2EsHp4hduqyfNdyTBQZqk0C
         FPDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543514; x=1798148314;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/mw9MRLyLESc8KIvtqveP6obTMbEMi6oIn8oBDFbEyA=;
        b=U0j6gSi+iIWTXI9famB9KEdu+oW/IR5/8kxKP/qy0xKehBrWygJVWZKxDliZ//kPt/
         y64U0h69GH2/QSydY3vapYm5oLLKonF6xVN13a17IsM2gOAM+9QYWvm/HBfZdDOfcbaS
         5dtMEc1AGMXOGkOds1nURFm9cSXlXn3FKK3ugFp05avrBuYqyimY8ujaZlNLrQqqMXsl
         VPMAK/sAADYUVYjCRXyJdMUZFFLVWqSbHCi1YInSw6//K6u9EgtOHnVRbkFQgJvvOM7r
         grKgi9s1pXk5wZPcIqbeGhDHSWMdHZQDZWswOVWxlvsXBV7eOdCCAnnlDn8G3XueMkQp
         Bt5Q==
X-Forwarded-Encrypted: i=1; AL+hErEcxqE4MuQPCudRuUsFMfYfV46LjBm0RUYbwgYNiM3p87RzGKIFPHiexkfKM4gIdasQIRo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2guBPA9jYNwBRihSW8H9UnyvIUZINLEiTNnq6itbvoP55tUHM
	XgQVevhGvCxmHcwSbvqiFU7ioV5o/7NO5uX3L/zhbm26E4+hbaW34Glif1ex6+WkGSU=
X-Gm-Gg: AZFdTZfe5oQRxUWkeklAB0T3tMpIazw+bFKnRggtKt0SrHd7DUnYEXKvlAy/I8X+NCU
	xwCik/gEpSxTGb6AWeB5Gf5bi4XjFYJeuAUn9Anq+iTVlwjjqZCKEm4WZ9TvXWq/4Ik5DXJ2fVT
	nLUt4tKOg22Fa4ym/4OneW3poORj8sDvo9V52XPVUq+vRKa8qcw16Ipb0ZSV6HGqpyow0DsVHhv
	5OROoFLZHmemFQ81b6OSwdxGneVTv9ymWDe7Aq2544+pX+jVs+Jdcb9YjYJJjszWcC+GggbP67H
	BZc5dt4XXNva4zQz/86LJKl1TERkR5/t8L9EAUWc52MiVRRGrfMqKUb9UD5lTi9r1DTxwG0H6Lo
	MZQcGfUaJqmBYDEhqjJWla0dtAFc1iZNBF+NRnNYlRZda1d78CSKsHDHFBKI5VX862HyXTtnq07
	ci+Nb38emzmVo25o+FOcr+ZTAqfVx6YVSNbI+JnmUPU6aemgHUL1C1cF4rRtDS1sP2JxlZu7iHj
	SToNFbkV9fU5jJARUdhT+IanLj3FNTpMTKiKrhgiHDoT1Upvd4W+CzjC1PL3HdLxqIM/Fo6FWQE
	WeUJxh3st2a81rChLptCtUZLIUnxHWRIHVIvw+4a047klkar80qmSIXd94PoTgiGpsZ2ECrIBug
	Pu1oVcfdAXZIL29Y0Qbg9eA==
X-Received: by 2002:a17:90a:1216:b0:3b3:ff70:4d0d with SMTP id 98e67ed59e1d1-3b97013dd13mr1933519a91.14.1797543514333;
        Thu, 17 Dec 2026 13:38:34 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:33 -0800 (PST)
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
Subject: [PATCH v8 19/24] hw/arm/virt: Move virt_flash_create() to machvirt_init()
Date: Thu, 17 Dec 2026 15:37:52 -0600
Message-ID: <20261217213757.2945959-20-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

For confidential VMs we'll want to skip flash device creation.
Unfortunately, in virt_instance_init() the machine->cgs member has not
yet been initialized, so we cannot check whether confidential guest is
enabled. Move virt_flash_create() to machvirt_init(), where we can
access the machine->cgs member.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/virt.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 9d53ed4d51ca..f1ca233a1566 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -2922,6 +2922,8 @@ static void machvirt_init(MachineState *machine)
     unsigned int smp_cpus = machine->smp.cpus;
     unsigned int max_cpus = machine->smp.max_cpus;
 
+    virt_flash_create(vms);
+
     possible_cpus = mc->possible_cpu_arch_ids(machine);
 
     /*
@@ -4444,8 +4446,6 @@ static void virt_instance_init(Object *obj)
 
     vms->virtio_transports = NUM_VIRTIO_TRANSPORTS;
 
-    virt_flash_create(vms);
-
     vms->oem_id = g_strndup(ACPI_BUILD_APPNAME6, 6);
     vms->oem_table_id = g_strndup(ACPI_BUILD_APPNAME8, 8);
     cxl_machine_init(obj, &vms->cxl_devices_state);
-- 
2.53.0

